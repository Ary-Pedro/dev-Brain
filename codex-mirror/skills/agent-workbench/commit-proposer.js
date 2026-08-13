#!/usr/bin/env node

/**
 * Phase 6: Commit Automation
 *
 * Proposes commits + pushes based on artifacts & validation.
 *
 * Input: { artifacts, validationResults, routingCard }
 * Output: { commitProposal, readyToPush }
 */

async function generateCommitMessage(artifacts, routingCard) {
  const typeEmojis = {
    bug: '🐛',
    feature: '✨',
    refactor: '♻️',
    docs: '📝',
    audit: '🔍'
  };

  const type = routingCard.type || 'chore';
  const emoji = typeEmojis[type] || '🔧';

  const files = artifacts.slice(0, 3).join(', ');
  const summary = `${emoji} ${type}: auto-fix via ${routingCard.primaryAgent}`;
  const body = `Files: ${files}\nValidation: pass\nAgent: ${routingCard.primaryAgent}`;

  return `${summary}\n\n${body}\n\nCo-Authored-By: Claude Haiku 4.5 <noreply@anthropic.com>`;
}

async function main(artifacts, validationResults, routingCard = {}) {
  try {
    const allValid = validationResults.every(v => v.status === 'pass');

    if (!allValid) {
      return {
        success: false,
        error: 'Validation failed',
        readyToPush: false
      };
    }

    const commitMessage = await generateCommitMessage(artifacts, routingCard);

    return {
      success: true,
      commitProposal: {
        message: commitMessage,
        files: artifacts,
        validators: validationResults.map(v => v.validator)
      },
      readyToPush: true
    };
  } catch (error) {
    return { success: false, error: error.message, readyToPush: false };
  }
}

module.exports = { main, generateCommitMessage };

if (require.main === module) {
  const artifacts = ['file1', 'file2'];
  const results = [{ validator: 'pytest', status: 'pass' }];
  const routing = { type: 'bug', primaryAgent: 'cavecrew-builder' };
  main(artifacts, results, routing).then(r => console.log(JSON.stringify(r, null, 2)));
}
