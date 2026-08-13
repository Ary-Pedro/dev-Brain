#!/usr/bin/env node

/**
 * Phase 2: Routing Card Generation
 *
 * Analyzes user request + code context.
 * Generates routing card: type, agents, applicable skills, MCP queries.
 *
 * Input: { userRequest, codeContext, brainVault }
 * Output: { routingCard }
 */

const fs = require('fs');
const path = require('path');

/**
 * Parse request intent from user input
 */
function parseIntent(userRequest) {
  const lower = userRequest.toLowerCase();

  const typeMap = {
    bug: [
      'bug', 'error', 'crash', 'fail', 'wrong', 'break',
      'race', 'deadlock', 'leak', 'not close', 'não fecha'
    ],
    feature: [
      'add', 'implement', 'new', 'support', 'enable', 'feature',
      'nova', 'implementar', 'suporte'
    ],
    refactor: [
      'refactor', 'reorganize', 'simplify', 'improve', 'dedup',
      'extract', 'reorganizar', 'simplificar'
    ],
    docs: [
      'doc', 'document', 'readme', 'comment', 'explain',
      'documentação', 'comentário'
    ],
    audit: [
      'review', 'audit', 'check', 'security', 'coverage',
      'revisar', 'auditoria'
    ],
    research: [
      'how', 'why', 'best practice', 'trend', 'analyze',
      'como', 'por que', 'análise'
    ]
  };

  let detectedType = 'investigation';
  let confidence = 0.5;

  for (const [type, keywords] of Object.entries(typeMap)) {
    const matches = keywords.filter(kw => lower.includes(kw)).length;
    const score = matches / keywords.length;
    if (score > confidence) {
      detectedType = type;
      confidence = 0.5 + (score * 0.45); // 0.5 — 0.95
    }
  }

  // Extract keywords
  const keywords = userRequest
    .split(/[\s,.:;!?()[\]{}]+/)
    .filter(w => w.length > 3)
    .slice(0, 10);

  return {
    type: detectedType,
    confidence: Math.min(confidence, 0.99),
    keywords,
    rawRequest: userRequest
  };
}

/**
 * Score applicable skills from Brain Vault
 */
function rankSkills(intent, brainVault) {
  const skills = brainVault.skills || [];
  const scored = [];

  skills.forEach(skill => {
    let score = 0.3; // baseline

    // TF-IDF: keyword match in skill name/description
    const skillName = skill.name || 'unknown';
    const skillDesc = skill.description || '';
    const skillText = `${skillName} ${skillDesc}`.toLowerCase();
    const keywordCount = intent.keywords.length || 1; // avoid division by zero
    const matches = intent.keywords.filter(kw => skillText.includes(kw.toLowerCase())).length;
    const tfidf = (matches / keywordCount) * 0.3;

    // Phase appropriateness
    const phaseScore = skill.phase && skill.phase.includes(intent.type) ? 0.3 : 0.1;

    // Recency (assume skills used recently score higher)
    const recency = 0.2; // placeholder

    score = tfidf + phaseScore + recency;

    scored.push({
      ...skill,
      score: Math.min(score, 0.99),
      reason: `TF-IDF: ${matches}/${intent.keywords.length} keywords matched`
    });
  });

  return scored.sort((a, b) => b.score - a.score).slice(0, 3);
}

/**
 * Route primary + secondary agents
 */
function routeAgents(intent, brainVault) {
  const agentMap = {
    bug: ['cavecrew-investigator', 'cavecrew-builder'],
    feature: ['/plan', 'cavecrew-builder', 'cavecrew-reviewer'],
    refactor: ['/simplify', 'cavecrew-builder', 'cavecrew-reviewer'],
    docs: ['main', null],
    audit: ['cavecrew-reviewer', 'cavecrew-investigator'],
    research: ['main', null],
    investigation: ['cavecrew-investigator', null]
  };

  const agents = agentMap[intent.type] || ['main', null];
  return {
    primary: agents[0] || 'main',
    secondary: agents.slice(1).filter(Boolean)
  };
}

/**
 * Plan MCP queries needed
 */
function planMCPQueries(intent, brainVault) {
  const queryMap = {
    bug: ['github', 'web-search'],
    feature: ['figma', 'linear'],
    refactor: ['github'],
    docs: [],
    audit: ['github'],
    research: ['web-search', 'github'],
    investigation: ['github', 'figma', 'linear']
  };

  const servers = queryMap[intent.type] || [];
  return servers
    .filter(server => {
      const mcp = brainVault.mcp_servers || [];
      return mcp.some(m => m.name === server || m.name.includes(server));
    })
    .map(server => ({
      server,
      query: `context for: ${intent.keywords.slice(0, 3).join(' ')}`,
      priority: server === 'figma' ? 'high' : 'low'
    }));
}

/**
 * Generate routing card
 */
function generateRoutingCard(intent, brainVault) {
  const applicableSkills = rankSkills(intent, brainVault);
  const agents = routeAgents(intent, brainVault);
  const mcpQueries = planMCPQueries(intent, brainVault);

  return {
    type: intent.type,
    confidence: intent.confidence,
    intent: intent.rawRequest,
    keywords: intent.keywords,
    urgency: intent.type === 'bug' ? 'high' : intent.type === 'feature' ? 'medium' : 'low',
    primaryAgent: agents.primary,
    secondaryAgents: agents.secondary,
    applicableSkills: applicableSkills.map(s => ({
      name: s.name,
      score: s.score,
      reason: s.reason
    })),
    mcpQueries,
    phase: intent.type === 'bug' ? 'discover→implement→validate'
      : intent.type === 'feature' ? 'design→implement→document'
      : intent.type === 'refactor' ? 'design→implement→validate'
      : 'execute',
    executionModel: mcpQueries.length > 0 ? 'parallel' : 'sequential'
  };
}

/**
 * Main entry point
 */
function main(userRequest, codeContext = {}, brainVault = {}) {
  try {
    const intent = parseIntent(userRequest);
    const routingCard = generateRoutingCard(intent, brainVault);
    return { routingCard, success: true };
  } catch (error) {
    return {
      routingCard: null,
      success: false,
      error: error.message
    };
  }
}

// Export for use in orchestration
module.exports = { main, parseIntent, rankSkills, routeAgents, planMCPQueries, generateRoutingCard };

// CLI usage
if (require.main === module) {
  const userRequest = process.argv[2] || 'Bug: Session não fecha';
  const result = main(userRequest);
  console.log(JSON.stringify(result, null, 2));
}
