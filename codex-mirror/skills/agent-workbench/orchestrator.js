#!/usr/bin/env node

/**
 * Agent Workbench Orchestrator
 *
 * Coordinates all 6 phases end-to-end:
 * 1. Brain Vault Discovery (via hook)
 * 2. Routing Card Generation
 * 3. MCP Parallel Context Injection
 * 4. Agent Execution
 * 5. Validation Automation
 * 6. Commit Automation
 *
 * Input: { userRequest, brainVault, codeContext }
 * Output: { final_commit, agents_executed, validation_status }
 */

const routingEngine = require('./routing-engine');
const mcpOrchestrator = require('./mcp-orchestrator');
const agentExecutor = require('./agent-executor');
const validator = require('./validator');
const commitProposer = require('./commit-proposer');

async function orchestrate(userRequest, brainVault = {}, codeContext = {}) {
  try {
    // Phase 2: Routing Card
    const { routingCard, success: phase2Ok, error: phase2Error } = routingEngine.main(userRequest, codeContext, brainVault);
    if (!phase2Ok) throw new Error('Phase 2 failed: ' + (phase2Error || 'routing engine error'));

    // Phase 3: MCP Parallel Context Injection
    const { injectedContext, mcpResults, success: phase3Ok, error: phase3Error } =
      await mcpOrchestrator.main(routingCard.mcpQueries, routingCard, 6000);
    if (!phase3Ok) throw new Error('Phase 3 failed: ' + (phase3Error || 'MCP injection error'));

    // Phase 4: Agent Execution
    const { artifacts, agents_executed, success: phase4Ok, error: phase4Error } =
      await agentExecutor.main(routingCard, injectedContext, codeContext);
    if (!phase4Ok) throw new Error('Phase 4 failed: ' + (phase4Error || 'agent execution error'));

    // Phase 5: Validation
    const { validationResults, ready_to_commit, success: phase5Ok, error: phase5Error } =
      await validator.main(artifacts, codeContext);
    if (!phase5Ok) throw new Error('Phase 5 failed: ' + (phase5Error || 'validation error'));

    // Phase 6: Commit Automation
    let commitProposal = null;
    if (ready_to_commit) {
      const { commitProposal: proposal, success: phase6Ok, error: phase6Error } =
        await commitProposer.main(artifacts, validationResults, routingCard);
      if (!phase6Ok) throw new Error('Phase 6 failed: ' + (phase6Error || 'commit proposal error'));
      commitProposal = proposal;
    }

    return {
      success: true,
      phases: {
        routing_card: routingCard,
        mcp_context: { queries: mcpResults.length, complete: true },
        agents_executed,
        validation_results: validationResults,
        commit_proposal: commitProposal
      },
      ready_for_push: ready_to_commit && commitProposal !== null
    };
  } catch (error) {
    return {
      success: false,
      error: error.message,
      phase_failed: error.message
    };
  }
}

module.exports = { orchestrate };

if (require.main === module) {
  const sampleRequest = 'Bug: Session não fecha após logout';
  const sampleBrain = { skills: [], agents: [], mcpServers: [] };

  orchestrate(sampleRequest, sampleBrain).then(result => {
    console.log(JSON.stringify(result, null, 2));
  });
}
