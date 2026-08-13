#!/usr/bin/env node

/**
 * Phase 3: MCP Parallel Context Injection
 *
 * Executes MCP queries in parallel (non-blocking).
 * Results injected into context as they arrive.
 *
 * Input: { mcpQueries, routingCard, timeout }
 * Output: { mcpResults, injectedContext }
 */

/**
 * Mock MCP implementations (real ones would call actual APIs)
 */
const mcpMocks = {
  figma: async (query) => {
    await new Promise(r => setTimeout(r, 2500)); // 2-3 sec
    return {
      server: 'figma',
      query,
      results: {
        design_tokens: ['--gd-primary', '--gd-surface'],
        components: ['Button', 'Modal', 'Table'],
        exports: ['component_library.json']
      }
    };
  },

  linear: async (query) => {
    await new Promise(r => setTimeout(r, 1500)); // 1-2 sec
    return {
      server: 'linear',
      query,
      results: {
        issue: { id: 'ENG-123', title: 'Session closure bug', acceptance: '...' },
        sprint: 'Sprint 47',
        team: 'backend'
      }
    };
  },

  github: async (query) => {
    await new Promise(r => setTimeout(r, 2500)); // 2-3 sec
    return {
      server: 'github',
      query,
      results: {
        recent_issues: ['#4521', '#4513', '#4498'],
        recent_prs: ['#4520', '#4519'],
        commit_history: ['abc123 fix: ...', 'def456 feat: ...']
      }
    };
  },

  'web-search': async (query) => {
    await new Promise(r => setTimeout(r, 4000)); // 3-5 sec
    return {
      server: 'web-search',
      query,
      results: {
        sources: ['source1.com', 'source2.com'],
        snippets: ['Relevant info about ' + query]
      }
    };
  }
};

/**
 * Execute single MCP query
 */
async function executeMCPQuery(query) {
  const { server, query: q } = query;
  const executor = mcpMocks[server];

  if (!executor) {
    return {
      server,
      error: `Unknown MCP server: ${server}`,
      result: null
    };
  }

  try {
    const result = await executor(q);
    return { ...result, success: true };
  } catch (error) {
    return {
      server,
      error: error.message,
      success: false
    };
  }
}

/**
 * Execute all MCP queries in parallel (non-blocking)
 */
async function executeQueriesParallel(mcpQueries, timeout = 6000) {
  const promises = mcpQueries.map(q => {
    let timeoutHandle;
    return Promise.race([
      executeMCPQuery(q),
      new Promise((_, reject) => {
        timeoutHandle = setTimeout(() => reject(new Error(`${q.server} timeout`)), timeout);
      })
    ]).catch(error => ({
      server: q.server,
      error: error.message,
      success: false
    })).finally(() => {
      if (timeoutHandle) clearTimeout(timeoutHandle);
    });
  });

  const results = await Promise.all(promises);
  return results;
}

/**
 * Inject results into context
 */
function injectContext(mcpResults, routingCard) {
  const context = {
    routing_card: routingCard,
    mcp_results: {},
    injected_at: new Date().toISOString(),
    completion_percentage: 100 // default: no queries = 100% complete
  };

  if (mcpResults.length === 0) return context; // no queries, nothing to inject

  let successful = 0;
  mcpResults.forEach(result => {
    if (result.success) {
      context.mcp_results[result.server] = result.results;
      successful++;
    }
  });

  context.completion_percentage = (successful / mcpResults.length) * 100;

  return context;
}

/**
 * Main orchestration
 */
async function main(mcpQueries, routingCard, timeout = 6000) {
  try {
    // Start queries in parallel (non-blocking)
    const mcpResults = await executeQueriesParallel(mcpQueries, timeout);

    // Inject into context
    const injectedContext = injectContext(mcpResults, routingCard);

    return {
      success: true,
      mcpResults,
      injectedContext,
      timing: `${mcpResults.length} queries in parallel`
    };
  } catch (error) {
    return {
      success: false,
      error: error.message,
      mcpResults: [],
      injectedContext: {}
    };
  }
}

// Export
module.exports = { main, executeMCPQuery, executeQueriesParallel, injectContext };

// CLI usage
if (require.main === module) {
  const mockQueries = [
    { server: 'figma', query: 'design tokens' },
    { server: 'github', query: 'recent session handover issues' }
  ];
  const mockRouting = { type: 'bug', agents: ['investigator'] };

  main(mockQueries, mockRouting).then(result => {
    console.log(JSON.stringify(result, null, 2));
  });
}
