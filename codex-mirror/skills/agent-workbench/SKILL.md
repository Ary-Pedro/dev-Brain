# Agent Workbench — Skill Manifesto

**name:** agent-workbench  
**description:** Request analysis, routing card generation, skill ranking, MCP query planning  
**phase:** all  
**version:** 1.0

---

## Overview

Este skill encapsula a **lógica de request analysis** do Agent Workbench:

1. **Parse intent** de entrada natural language + código context
2. **Rank applicable skills** por relevância + recência
3. **Identify required agents** (cavecrew-builder, cavecrew-reviewer, cavecrew-investigator)
4. **Plan MCP queries** (se necessário: design, issues, code history)
5. **Generate routing card** (JSON estruturado)

Output é **context bundle** que injeta no system prompt do main agent.

---

## Request Classification

Parse user input e código context para **intent + keywords + urgency**.

```
TYPE MAPPING:
  bug         → "Session não fecha", "erro 500", "race condition", "memory leak"
  feature     → "Add dark mode", "nova integração", "suporte a X", "implement"
  refactor    → "Reorganizar", "simplify", "improve perf", "dedup", "extract"
  docs        → "documentação", "README", "API docs", "comentários"
  audit       → "review", "security scan", "test coverage", "compliance"
  research    → "como funciona", "best practices", "trend", "análise"
  investigation → "where is X", "what calls Y", "find refs", "deep dive"
```

**Confidence score:** 0.0 — 1.0 (higher = more certain about type)

---

## Skill Ranking Algorithm

Score cada skill pela:

1. **Title + description TF-IDF** contra user request (0.0 — 1.0)
2. **Historical recency** no repo (skills usadas recentemente score mais alto) (0.0 — 1.0)
3. **Phase appropriateness** (design phase → /plan, implementation → cavecrew-builder) (0.0 — 1.0)
4. **Model compatibility** (haiku < sonnet < opus; pick based on task complexity)

**Formula:** `score = 0.4 * tfidf + 0.3 * recency + 0.3 * phase_match`

Top 3 skills para injection no context.

---

## Agent Routing Rules

```
TYPE        | PRIMARY AGENT           | SECONDARY AGENTS
------------|-------------------------|----------------------------------
bug         | cavecrew-investigator   | cavecrew-builder (if fix found)
feature     | /plan (architect)       | cavecrew-builder, cavecrew-reviewer
refactor    | /simplify               | cavecrew-builder, cavecrew-reviewer
docs        | main agent (claude)     | (no subagents)
audit       | cavecrew-reviewer       | cavecrew-investigator (if research)
research    | main agent + web search | (no subagents)
investigation | cavecrew-investigator | (no secondary)
```

**Execution model:**
- PRIMARY = agent que lidera
- SECONDARY = delegações paralelas (não blocking)
- Cada agent roda com isolated context (fixture-style)

---

## MCP Query Planning

Baseado em type + keywords, plan quais MCP servers querying necessários:

```
TYPE        | MCP SERVERS              | QUERY EXAMPLES
------------|--------------------------|--------------------------------------------------
feature     | figma, linear, notion    | design ref (figma), acceptance criteria (linear)
bug         | github, web-search       | similar issues, external context
refactor    | github                   | commit history, co-authors patterns
docs        | (none)                   | standard doc patterns
audit       | github                   | PR history, code review comments
research    | web-search, github       | external sources, repo history
investigation | github, figma, linear  | issue context, design, related code
```

**Execution:** All MCP queries run in parallel (non-blocking). Results injected into context as they arrive.

---

## Routing Card Format

JSON output após request analysis:

```json
{
  "type": "bug|feature|refactor|docs|audit|research|investigation",
  "confidence": 0.95,
  "intent": "Fix Session not closing on handover cancel",
  "keywords": ["session", "close", "handover", "cancel", "race"],
  "urgency": "high|medium|low",
  "primaryAgent": "cavecrew-investigator|/plan|cavecrew-builder|main",
  "secondaryAgents": ["cavecrew-builder", "cavecrew-reviewer"],
  "applicableSkills": [
    { "name": "caveman", "score": 0.92, "reason": "compress communication" },
    { "name": "/code-review", "score": 0.88, "reason": "if diff review needed" },
    { "name": "/verify", "score": 0.85, "reason": "validate tests after fix" }
  ],
  "mcpQueries": [
    { "server": "github", "query": "recent handover-related issues", "priority": "high" },
    { "server": "web-search", "query": "race condition patterns session.close", "priority": "low" }
  ],
  "phase": "discover|design|implement|validate|document",
  "executionModel": "sequential|parallel|event-driven"
}
```

---

## Inter-Agent Communication Protocol

When delegating to cavecrew agents or skills:

### Request format (wenyan-ultra)
```
cavecrew-investigator: Session.close() defs? race signs?
cavecrew-builder: apps/chat/routing.py L55-65. Lock guard on cancel path.
```

### Response format (caveman-ultra)
```
cavecrew-investigator: "Defs: apps/chat/routing.py:55, services:182, tasks:43"
cavecrew-builder: "apps/chat/routing.py:55-65 — guard added"
cavecrew-reviewer: "path:line: 🔴 severity: problem. fix."
```

### No back-and-forth
Each delegation is one-shot: agent reads full context, executes, returns.

---

## Implementation Status

All 6 phases + orchestrator fully implemented.

### Phase Files

| Phase | File | Role | Status |
|-------|------|------|--------|
| 1 | `hooks/brain-vault-init.js` | SessionStart hook: discover skills/agents/MCP, cache | ✅ Done |
| 2 | `skills/agent-workbench/routing-engine.js` | Parse intent, rank skills, route agents, plan MCP queries | ✅ Done |
| 3 | `skills/agent-workbench/mcp-orchestrator.js` | Execute MCP queries in parallel, inject context non-blocking | ✅ Done |
| 4 | `skills/agent-workbench/agent-executor.js` | Delegate to cavecrew agents (investigator, builder, reviewer) | ✅ Done |
| 5 | `skills/agent-workbench/validator.js` | Run pytest, mypy, ruff, lint-imports, security audit | ✅ Done |
| 6 | `skills/agent-workbench/commit-proposer.js` | Generate commit message, validate push readiness | ✅ Done |
| 7 | `skills/agent-workbench/orchestrator.js` | Coordinate phases 2-6 end-to-end | ✅ Done |

### Execution Flow

```
User Request
    ↓
[Phase 1: Brain Vault] ← SessionStart hook (cached 30min)
    ↓
[Phase 2: Routing Card] ← routing-engine.js (parse intent, rank skills, route agents)
    ↓
[Phase 3: MCP Parallel] ← mcp-orchestrator.js (run web-search, github, linear, figma in parallel)
    ↓
[Phase 4: Agent Exec] ← agent-executor.js (delegate to cavecrew + inter-agent flow)
    ↓
[Phase 5: Validation] ← validator.js (pytest, mypy, ruff, security)
    ↓
[Phase 6: Commit] ← commit-proposer.js (craft message, ready_to_push status)
    ↓
Ready for git commit + push
```

---

## Examples

### Example 1: Bug Fix

**User input:** "Session não fecha quando handover cancelado"

**Routing card:**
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
    { "server": "github", "query": "recent handover issues" }
  ]
}
```

**Execution (wenyan-ultra inter-agent):**
```
investigator: Session.close() handover path? race signs?
→ "Defs: routing.py:55, webhooks.py:128. Risk: L57 lock not acquired at high concurrency."

builder: routing.py:55-65 race guard needed. Lock on cancel path.
→ "routing.py:55-65 guard added. webhooks.py:128 context updated."

verify: tests/chat/test_handover.py
→ "42 passed, +3% coverage"
```

**Final output (caveman-ultra):**
```
✅ Session.close race fixed.

apps/chat/routing.py:55-65 — guard added (lock on cancel path)
apps/webhooks/inbound.py:128 — context updated (now inherits lock)

Tests: 42 passed, +3% coverage
Commit: ready

Rock? 👍
```

### Example 2: Feature Implementation

**User input:** "Add dark mode support"

**Routing card:**
```json
{
  "type": "feature",
  "confidence": 0.88,
  "primaryAgent": "/plan",
  "secondaryAgents": ["cavecrew-builder", "cavecrew-reviewer"],
  "applicableSkills": [
    { "name": "/plan", "score": 0.95 },
    { "name": "/simplify", "score": 0.80 }
  ],
  "mcpQueries": [
    { "server": "figma", "query": "dark mode design tokens" },
    { "server": "linear", "query": "dark mode acceptance criteria" }
  ]
}
```

**Execution:**
```
/plan: Design dark mode architecture (tailwind tokens, CSS vars, theme context)
→ [plan document]

builder: Implement per plan (frontend + backend theme storage)
→ "frontend/src/Theme.tsx + apps/auth/models.py updated"

reviewer: Diff validation (a11c, contrast ratios, mobile responsiveness)
→ "✅ All checks pass. Design system compliant."
```

---

## Validation & Testing

### Unit: Routing Card Generation
```bash
node -e "
const logic = require('./agent-workbench-logic.js');
const card = logic.generateRoutingCard('Bug: Session não fecha');
console.log(JSON.stringify(card, null, 2));
// Expect: type=bug, confidence>0.9, primaryAgent=cavecrew-investigator
"
```

### Integration: MCP Query Parallelization
```bash
# Simula request + MCP queries
# Expect: all queries queued, none blocking main agent
```

### E2E: Full Bug → Fix → Commit
```bash
cd /path/to/repo
# Input: Bug description
# Expected: commit message proposed with validation results
```

---

## References

- [Claude API Docs — Multi-Agent Sessions](https://platform.claude.com/docs/en/managed-agents/multi-agent)
- [Obsidian Component Lifecycle](https://deepwiki.com/obsidianmd/obsidian-api/3-plugin-development)
- [Playwright Fixtures & Isolation](https://testdino.com/blog/playwright-architecture)

