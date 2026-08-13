# Agent Workbench — Autonomous Orchestration System

Full-stack request-to-commit automation for Claude Code: intelligent routing, parallel MCP queries, agent delegation, validation, and git automation.

---

## System Architecture

### Core Phases (End-to-End)

```
SessionStart
    ↓
[Phase 1] Brain Vault Discovery (via hook)
    ↓ (cached 30min, ~500 tokens)
[Phase 2] Request Analysis → Routing Card
    ↓ (parse intent, rank skills, route agents, plan MCP)
[Phase 3] MCP Parallel Context Injection (non-blocking)
    ↓ (web-search, github, linear, figma in parallel, 2-5sec)
[Phase 4] Agent Execution (cavecrew delegation)
    ↓ (investigator, builder, reviewer with isolated context)
[Phase 5] Validation Automation (tests, lint, type-check)
    ↓ (pytest, mypy, ruff, security audit)
[Phase 6] Commit Automation (proposal + push readiness)
    ↓
Ready for `git commit && git push`
```

---

## Files & Roles

### Phase 1: Brain Vault (SessionStart Hook)

**File:** `hooks/brain-vault-init.js`  
**Trigger:** SessionStart event  
**Output:** `~/.claude/.brain-vault-cache.json` (30min TTL)

Discovers and caches:
- Available skills (from `~/.claude/skills/*/SKILL.md`)
- Cavecrew agents (builder, reviewer, investigator)
- MCP servers (from `settings.json`)
- Project context (CLAUDE.md, git root, repo type)
- Code landmarks (project memory)

Cache prevents redundant discovery every session.

### Phase 2: Routing Card Generation

**File:** `skills/agent-workbench/routing-engine.js`  
**Input:** `{ userRequest, codeContext, brainVault }`  
**Output:** `{ routingCard, success }`

Analyzes request to produce:
- **Type detection** (bug, feature, refactor, docs, audit, research, investigation)
- **Confidence score** (0.5–0.99)
- **Skill ranking** (TF-IDF + recency + phase appropriateness)
- **Agent routing** (primary + secondary)
- **MCP query planning** (which servers to query, what questions)
- **Execution model** (sequential vs parallel vs event-driven)

Example output:
```json
{
  "type": "bug",
  "confidence": 0.95,
  "primaryAgent": "cavecrew-investigator",
  "secondaryAgents": ["cavecrew-builder"],
  "applicableSkills": [
    { "name": "caveman", "score": 0.92 },
    { "name": "/verify", "score": 0.88 }
  ],
  "mcpQueries": [
    { "server": "github", "query": "recent session issues", "priority": "high" }
  ]
}
```

### Phase 3: MCP Parallel Context Injection

**File:** `skills/agent-workbench/mcp-orchestrator.js`  
**Input:** `{ mcpQueries, routingCard, timeout=6000ms }`  
**Output:** `{ mcpResults, injectedContext }`

Executes routing card's MCP queries in parallel:
- Web-search (external knowledge, 3–5sec)
- GitHub (code history, PRs, issues, 2–3sec)
- Linear (acceptance criteria, sprint context, 1–2sec)
- Figma (design tokens, components, 2–3sec)

**Non-blocking:** Main agent proceeds while MCP results arrive asynchronously. Completion percentage tracked.

### Phase 4: Agent Execution

**File:** `skills/agent-workbench/agent-executor.js`  
**Input:** `{ routingCard, injectedContext, codeContext }`  
**Output:** `{ agents_executed, artifacts, ready_for_validation }`

Delegates to cavecrew agents sequentially:
1. **cavecrew-investigator** (read-only): find definitions, references, risks
2. **cavecrew-builder** (edit): implement fix/feature
3. **cavecrew-reviewer** (audit): check security, performance, correctness

Each agent receives:
- Full routing card (context of request)
- MCP-injected context (search results, issue details)
- Isolated tool set (only the tools it needs)
- Wenyan-ultra protocol (compressed inter-agent communication)

Artifacts (modified files) collected for next phase.

### Phase 5: Validation Automation

**File:** `skills/agent-workbench/validator.js`  
**Input:** `{ artifacts, codeContext }`  
**Output:** `{ validationResults, ready_to_commit }`

Runs validators on artifacts:
- **pytest** (unit + integration tests, coverage ≥85%)
- **mypy** (type checking, strict mode)
- **ruff** (linting, code quality)
- **lint-imports** (SOA boundary enforcement)
- **security audit** (encryption, tenant isolation, auth)
- **vitest** (frontend tests, if applicable)

All must pass before proceeding. If any fail, loops back to Phase 4 for fix.

### Phase 6: Commit Automation

**File:** `skills/agent-workbench/commit-proposer.js`  
**Input:** `{ artifacts, validationResults, routingCard }`  
**Output:** `{ commitProposal, readyToPush }`

Generates git commit:
- **Message format:** type emoji + type + scope + brief summary
- **Files:** all artifacts from Phase 4
- **Validators:** records which validators passed
- **Co-author:** standard footer (never self-assigned as co-author per user feedback)

Example:
```
🐛 bug: Session closure race condition

Files: apps/chat/routing.py, apps/chat/services.py
Validation: pytest (42 pass, 87% coverage), mypy (0 errors), ruff (0 violations), security (pass)
Agent: cavecrew-builder

Co-Authored-By: Claude Haiku 4.5 <noreply@anthropic.com>
```

### Phase 7: Orchestrator

**File:** `skills/agent-workbench/orchestrator.js`  
**Input:** `{ userRequest, brainVault, codeContext }`  
**Output:** `{ phases: { ... }, ready_for_push }`

Coordinates all 6 phases end-to-end, error handling, and final readiness check.

Usage:
```bash
node orchestrator.js
```

---

## Usage Examples

### Bug Fix (End-to-End)

User: "Session não fecha quando handover cancelado"

**Phase 2 routing:**
```json
{
  "type": "bug",
  "primaryAgent": "cavecrew-investigator",
  "secondaryAgents": ["cavecrew-builder"],
  "mcpQueries": [{"server": "github", "query": "handover issues"}]
}
```

**Phase 3 MCP:**
GitHub returns: Recent PRs on session handling, issue #423 "Session closure timeout".

**Phase 4 agents:**
- Investigator: Finds Session.close() def @ apps/chat/models.py:55, identifies race condition in cancel path
- Builder: Adds lock guard at apps/chat/routing.py:57–65
- Reviewer: Checks for timing issues, encryption compliance

**Phase 5 validation:**
```
pytest: 42 pass, 87% coverage ✓
mypy: 0 errors ✓
ruff: 0 violations ✓
security: tenant isolation verified ✓
```

**Phase 6 commit:**
```
🐛 bug(chat): Fix session closure race in cancel path

Files: apps/chat/routing.py, apps/chat/models.py
Validation: all pass
Agent: cavecrew-builder

Co-Authored-By: Claude Haiku 4.5 <noreply@anthropic.com>
```

→ Ready for push.

### Feature (UI + API)

User: "Add dark mode toggle to dashboard"

**Phase 2 routing:**
```json
{
  "type": "feature",
  "primaryAgent": "/plan",
  "secondaryAgents": ["cavecrew-builder", "cavecrew-reviewer"],
  "mcpQueries": [
    {"server": "figma", "query": "design tokens"},
    {"server": "linear", "query": "dark mode acceptance"}
  ]
}
```

**Phase 3 MCP:**
- Figma: Returns design tokens (--gd-primary, --gd-surface, --gd-dark-bg)
- Linear: Returns acceptance criteria from ENG-456

**Phase 4 agents:**
- /plan: Architects solution (context provider + Tailwind utilities)
- Builder (frontend): Adds ThemeProvider, useTheme hook, toggle button
- Builder (backend): Adds user preference API endpoint
- Reviewer: Checks accessibility (WCAG), performance (no flashing), i18n (all strings translated)

**Phase 5 validation:**
```
vitest: frontend tests pass ✓
pytest: 85% coverage on new endpoint ✓
i18n audit: PT-BR, EN-US, ES-ES keys added ✓
```

**Phase 6 commit:**
```
✨ feat(dashboard): Add dark mode toggle

Files: frontend/src/components/ThemeToggle.tsx, apps/accounts/views.py, ...
Validation: all pass
Agent: cavecrew-builder

Co-Authored-By: Claude Haiku 4.5 <noreply@anthropic.com>
```

---

## Configuration

### Brain Vault (Phase 1)

Cached 30 minutes. Invalidate early:
```bash
rm ~/.claude/.brain-vault-cache.json
```

### MCP Servers

Edit `~/.claude/settings.json` to add/remove MCP connections:
```json
{
  "mcp": {
    "servers": {
      "github": { "enabled": true },
      "figma": { "enabled": true },
      "linear": { "enabled": true },
      "web-search": { "enabled": true }
    }
  }
}
```

### Project Context

Each repo with a `CLAUDE.md` at root auto-discovered. Example:
- `~/devSpace/mailerWeb/mailerweb.panel.v2/CLAUDE.md` defines routing rules for mailerWeb
- `~/devSpace/anotherProject/CLAUDE.md` defines routing for another project

---

## Troubleshooting

### Phase X Failed

Check orchestrator output:
```bash
node orchestrator.js "Your request" 2>&1 | jq .phase_failed
```

### MCP Query Timeout

Increase timeout in `mcp-orchestrator.js`:
```javascript
main(mcpQueries, routingCard, 8000) // 8 seconds
```

### Brain Vault Out of Sync

Clear cache:
```bash
rm ~/.claude/.brain-vault-cache.json
```

Next session will rediscover.

---

## Architecture Decisions

### Why Parallel MCP?

- User waits 2–5 seconds for context, not 8–12 (sequential)
- Non-blocking: main agent can start analysis while MCP queries complete
- Timeout safety: individual query timeout vs global timeout

### Why Cavecrew Delegation?

- **Investigator** (haiku-fast, read-only): find relevant code, risks
- **Builder** (haiku-fast, edit): implement the fix
- **Reviewer** (haiku-fast, audit): verify correctness + security

Each has minimal tool set = faster execution + lower cost.

### Why Fixture Isolation?

Each agent receives only the context and tools it needs:
- Investigator: `Read`, `Grep`, `Bash` (no Write)
- Builder: `Read`, `Write`, `Edit` (can modify code)
- Reviewer: `Read`, `Bash`, `Grep` (audit-only)

Prevents accidental over-writes and makes reasoning clearer.

### Why wenyan-ultra for Inter-Agent?

Compresses communication between agents from ~200 tokens to ~20:
```
Instead of:
"Based on the investigation results, the race condition appears to be..."

Write:
"Race @ L57. Lock needed on cancel path."
```

Saves context budget for actual work.

---

## Integration with MailerWeb

Auto-detects `~/devSpace/mailerWeb/mailerweb.panel.v2/CLAUDE.md` and applies:
- Routing rules (bug in Django → backend domain)
- MCP auto-queries (always include github + linear)
- Mandatory checks (85% test coverage, tenant isolation, i18n)
- Brain Vault link (`../mailerweb-brain/`)

See `projects/mailerWeb/CLAUDE.md` for detailed routing.

---

## Performance Metrics

| Phase | Typical Duration | Cost (tokens) |
|-------|------------------|---------------|
| 1 (Discovery) | 0ms (cached) | 500 (first run only) |
| 2 (Routing) | 1–2sec | 1500–2000 |
| 3 (MCP) | 2–5sec (parallel) | 2000–4000 |
| 4 (Agents) | 5–15sec | 8000–20000 |
| 5 (Validation) | 3–10sec | 1000–2000 |
| 6 (Commit) | <1sec | 500–1000 |
| **Total** | **12–35sec** | **13k–30k** |

---

## Future Enhancements

- [ ] Loop-until-tests-pass: re-delegate builder if validation fails
- [ ] Multi-file batch edits: handle cross-app refactors
- [ ] Rollback on error: automatic revert if commit fails
- [ ] User feedback loop: "take another pass at this" → re-route with feedback
- [ ] Caching of MCP results: avoid re-querying same issue within 1 hour
- [ ] Cost estimation: predict tokens before delegating

---

## See Also

- `SKILL.md` — Full skill manifesto (intent, routing, MCP planning)
- `hooks/brain-vault-init.js` — Phase 1 implementation
- `routing-engine.js` — Phase 2 (request analysis)
- `mcp-orchestrator.js` — Phase 3 (parallel context)
- `agent-executor.js` — Phase 4 (cavecrew delegation)
- `validator.js` — Phase 5 (validation)
- `commit-proposer.js` — Phase 6 (commit + push)
- `orchestrator.js` — Phases 2–6 coordinator
