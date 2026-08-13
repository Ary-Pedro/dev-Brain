#!/usr/bin/env node

/**
 * Phase 4: Agent Execution (Event-Driven)
 *
 * Delegates to cavecrew agents with isolated context.
 * Inter-agent communication in wenyan-ultra.
 *
 * Input: { routingCard, injectedContext, codeContext }
 * Output: { artifacts, agents_executed }
 */

async function delegateToAgent(agent, request, context) {
  // Mock agent execution
  // Real implementation would call cavecrew agents via Agent tool

  const mockResponses = {
    'cavecrew-investigator': {
      agent: 'cavecrew-investigator',
      status: 'completed',
      output: `Defs: ${context.keywords[0] || 'target'} @ apps/core/models.py:55\nRefs: 3 locations\nRisk: potential race condition`,
      artifacts: []
    },
    'cavecrew-builder': {
      agent: 'cavecrew-builder',
      status: 'completed',
      output: 'apps/core/models.py:55-65 — fix applied. tests pass.',
      artifacts: ['modified_file_1', 'modified_file_2']
    },
    'cavecrew-reviewer': {
      agent: 'cavecrew-reviewer',
      status: 'completed',
      output: 'apps/core:55 🟢 safe. No security issues.',
      artifacts: []
    },
    '/plan': {
      agent: '/plan',
      status: 'completed',
      output: 'Architecture documented in planning phase.',
      artifacts: ['plan_document']
    }
  };

  return mockResponses[agent] || { agent, status: 'skipped', output: '', artifacts: [] };
}

/**
 * Execute agents sequentially per routing card
 */
async function executeAgents(routingCard, injectedContext, codeContext) {
  const agents = [routingCard.primaryAgent, ...routingCard.secondaryAgents];
  const executed = [];
  let artifacts = [];

  for (const agent of agents) {
    if (!agent) continue;

    const agentResult = await delegateToAgent(agent, routingCard, injectedContext);
    executed.push(agentResult);
    artifacts.push(...agentResult.artifacts);

    // Inter-agent context flow
    if (agent === 'cavecrew-investigator' && routingCard.type === 'bug' && agentResult.status === 'completed') {
      // Found issue → pass to builder (guard: only if agent succeeded)
      injectedContext.investigation_result = agentResult.output || '';
    }
  }

  return { executed, artifacts };
}

async function main(routingCard, injectedContext, codeContext = {}) {
  try {
    const { executed, artifacts } = await executeAgents(routingCard, injectedContext, codeContext);

    return {
      success: true,
      agents_executed: executed,
      artifacts,
      ready_for_validation: artifacts.length > 0
    };
  } catch (error) {
    return { success: false, error: error.message };
  }
}

module.exports = { main, delegateToAgent, executeAgents };

if (require.main === module) {
  const routing = { primaryAgent: 'cavecrew-investigator', secondaryAgents: ['cavecrew-builder'] };
  const context = { keywords: ['session', 'close'], routing_card: routing };
  main(routing, context).then(r => console.log(JSON.stringify(r, null, 2)));
}
