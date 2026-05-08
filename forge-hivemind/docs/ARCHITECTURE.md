# FORGE HIVEMIND — Architecture Decisions

## Why Multi-Agent Memory Is Hard

The gap analysis across all 7 source systems revealed a universal blind spot: NO system supports multi-agent memory sharing. Every system assumes a single agent operating in isolation. But modern AI workflows increasingly involve multiple agents — conductor patterns, swarm architectures, mixed-runtime fleets. HIVEMIND fills this gap.

## Why File-Based Sync (Not Network)

Traditional multi-agent coordination uses message queues, pub/sub, or shared databases. HIVEMIND uses files because:

1. **Universal compatibility**: Every agent can read/write files. Not every agent has network access.
2. **No infrastructure**: No Redis, no Kafka, no database server needed.
3. **Inspectable**: Humans can read `.hivemind/sync/pending/` with a text editor.
4. **Durable**: Files survive process crashes. Message queues may not.
5. **Auditable**: The entire history is on disk in human-readable markdown.

The tradeoff: sync is not real-time. Agents discover events at session boundaries (via hooks), not instantly. For most AI workflows, this is acceptable — sessions last minutes to hours, not milliseconds.

## Why Partition Ownership (Bellman's Law Extended)

Bellman's pointer architecture says "skills should be pointers." HIVEMIND extends this: agents should hold **write pointers** only to their owned domains. This prevents:

1. **Write storms**: Two agents updating the same concept simultaneously
2. **Authority confusion**: "Which version is canonical?"
3. **Silent corruption**: Agent overwrites knowledge it doesn't understand

The partition map is the coordination primitive. When you know who owns what, most conflicts dissolve before they happen.

## Why PSZN-Style Consensus

NeuralForge's PSZN engine uses multi-model adversarial verification. HIVEMIND adapts this for multi-agent disagreements:

- **Layer 1 (Authority)**: Does one agent have higher authority? (Conductor > Worker)
- **Layer 2 (Evidence)**: Which claim has more supporting sessions?
- **Layer 3 (Cross-Verify)**: Do independent observations confirm one claim?
- **Layer 4 (Escalation)**: Human decides when automation can't

This mirrors PSZN's Presupposition → Source → Counter-Evidence → Audit flow, adapted for agent coordination rather than model verification.

## Why Collective Learning Matters

The compounding loop (from Nate Jones) becomes exponentially more powerful with multiple agents:

- Single agent: learns from its own sessions
- Two agents: 2x observation surface
- N agents: N× observation surface, plus **emergent patterns** no single agent could see

The 3-agent minimum for pattern recognition prevents echo chambers — a pattern must be independently observed, not just parroted across agents.

## Relationship to FORGE RECALL and GENESIS

```
GENESIS → builds individual agent memory (Layer 1-6)
RECALL  → enhances existing agent memory (Layer 1-6)
HIVEMIND → coordinates BETWEEN agents (Layer 7: Coordination)
```

HIVEMIND is additive — it doesn't replace or modify the 6-layer model. It adds a coordination layer on top. Each agent still owns its complete 6-layer stack. HIVEMIND manages the space between stacks.

## Scoring vs Siblings

| Criterion | RECALL | GENESIS | HIVEMIND | Why Different |
|-----------|--------|---------|----------|---------------|
| Universality | 9 | 9 | 8 | Requires shared filesystem |
| Completeness | 10 | 10 | 9 | Coordination layer, not full rebuild |
| Self-Healing | 8 | 7 | 8 | Conflict detection is self-healing |
| Token Efficiency | 9 | 9 | 8 | Registry adds overhead |
| Distributable | 10 | 10 | 9 | Needs multi-agent context |
| Self-Improving | 7 | 8 | 10 | Collective learning is the core |
| **Weighted** | **8.85** | **8.80** | **8.55** | Single-agent skills score higher on universality |

HIVEMIND scores lower on universality because it requires a multi-agent environment — but when you NEED multi-agent coordination, it's the only option in the collection.
