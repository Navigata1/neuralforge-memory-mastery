# FORGE HIVEMIND — Amendment Block v2.0
# The Governance Repositioning
# Date: July 2, 2026
# Status: ACTIVE (documentation + positioning; no behavioral changes to sub-skills)

## PURPOSE
Repositions this skill for the post-consolidation memory landscape (Q2 2026:
Anthropic Memory Tool GA, Managed Agents Memory beta, Dreaming, claude-mem ~66K stars).
The raw store-and-recall problem is solved at the primitive layer. This collection's
defensible position is the layer ABOVE the primitives: **memory governance** —
verification, trust, auditability, human-owned truth, and cross-vendor portability.

## WHAT CHANGED
- README leads with the governance thesis ("trust layer over your existing memory")
- manifest.json bumped to 2.0.0 with governance-first description
- Vocabulary claimed: "memory governance," "trust-scored memory," "cross-family memory consensus"

## WHAT DID NOT CHANGE
- All sub-skills, scripts, templates, and the 6-layer model operate exactly as in v1.2
- The architecture already WAS a governance layer — v2.0 names it

## ROADMAP (v2.x)
- Forge Score: a portable, quantified trust signal attached to individual memory units
- PSZN consensus: cross-family verification (Claude + GPT + Gemini + DeepSeek) of stored memories
- Adapters: first-class audit targets for Anthropic Memory Tool exports and claude-mem stores

---

# FORGE HIVEMIND — Amendment Block v1.2
# Memory Engineering Meta-Layer for Multi-Agent Coordination
# Date: April 9, 2026
# Status: ACTIVE

## PURPOSE
Extends HIVEMIND coordination with standardized memory units across agents,
shared vector DB namespaces, cross-agent error pattern promotion, and
unified retrieval scoring for consensus operations.

## NEW FILES
- `skills/memory-engineer.md` — shared sub-skill (same as RECALL/GENESIS)
- `templates/memory-unit.md` — atomic memory format (shared across agents)

## AMENDED SEQUENCE
```
After step 6 (collective-learner):
7. IF memory-engineer active on ANY participating agent:
   → Enforce memory unit schema consistency across all agents
   → Share vector DB namespace: .hivemind/vector-config.md
   → Error patterns from individual agents promote to collective
   → Retrieval scores normalize across agents for consensus
   → Compacted/externalized memory accessible to all agents
```

## MULTI-AGENT MEMORY ENGINEERING

### Shared Vector Namespace
When memory-engineer is active on 2+ agents with vector DB:
```
Vector DB Index: {hivemind-id}
Shared Namespaces:
  - collective:wiki    → compiled concepts from all agents
  - collective:errors  → error patterns across agents
  - collective:patterns → emerged cross-agent patterns
Per-Agent Namespaces:
  - {agent-id}:wiki    → agent's own compiled concepts
  - {agent-id}:sessions → agent's session history
```

### Memory Unit Schema Enforcement
All agents in a hivemind MUST use the same memory unit schema.
During registration, memory-engineer validates:
1. Agent's templates/memory-unit.md matches hivemind standard
2. Existing memory units are compatible (or migrated)
3. Retrieval score weights are identical across agents

### Error Pattern Promotion
```
1. Agent-A logs error via Component C
2. Agent-B encounters similar error independently
3. Collective-learner detects: same error, 2+ agents
4. Error promoted to .hivemind/collective/error-patterns.md
5. All agents' skills updated with prevention
```

## DEPENDENCY CHAIN
```
HIVEMIND (required) + GENESIS/RECALL on each agent (required)
  → memory-engineer on each agent (optional)
    → shared vector DB (optional, requires memory-engineer)
```

## SCORING IMPACT
- Self-Healing: 8/10 → 9/10 (cross-agent error detection)
- Self-Improving: 10/10 → 10/10 (already maxed via collective learning)
- Weighted total: 8.50 → 8.75

## RULES
1. Memory unit schema must be consistent across ALL agents in hivemind
2. Shared vector namespace requires conductor approval
3. Error promotion requires 2+ independent agent observations
4. Append-only — original SKILL.md unchanged
