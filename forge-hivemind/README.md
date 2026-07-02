# FORGE HIVEMIND — The Synchronizer
## Universal Multi-Agent Memory Coordination System
### Version 2.0.0 | NeuralForge Memory Mastery Collection · The Memory Governance Layer

---

> **v2.0 — THE GOVERNANCE REFRAME.** Every major memory solution is locked to its ecosystem —
> Claude's memory doesn't travel to GPT, Gemini, or Cursor, and no vendor will ever verify
> memory *against* its competitors. FORGE HIVEMIND v2.0 is repositioned as the *cross-family
> consensus layer*: multiple agents — across runtimes AND model families — share memory units
> through a registry with conflict resolution, sync verification, and a trust trail on every
> unit. Cross-vendor consensus is only credible from a neutral layer. This is that layer.

## What It Does

FORGE HIVEMIND enables multiple AI agents to share, sync, and collectively improve a unified memory system. When a team of agents operates from shared knowledge — whether an OMX swarm, a Claude Code conductor with subagents, or a mixed-runtime fleet — HIVEMIND ensures they all see the same truth, resolve conflicts intelligently, and learn collectively.

**Philosophy**: Shared memory is a coordination problem, not a storage problem.

## How It Works

```
REGISTRY → CONSENSUS → PARTITION → SYNC → CONFLICT → EVOLVE
```

1. **REGISTRY**: Creates a shared memory registry multiple agents can read/write
2. **CONSENSUS**: When agents disagree, applies PSZN-style verification
3. **PARTITION**: Different agents own different memory domains (pointer-based)
4. **SYNC**: Event-driven propagation — changes flow without polling
5. **CONFLICT**: Merge strategies for concurrent writes
6. **EVOLVE**: Patterns seen by one agent become available to all

## The Shared Memory Model

HIVEMIND adds a coordination layer ON TOP of the 6-layer model from FORGE RECALL/GENESIS:

```
┌─────────────────────────────────────────┐
│          HIVEMIND COORDINATION          │
│  Registry │ Consensus │ Sync │ Evolve  │
├─────────────────────────────────────────┤
│  Agent A        │  Agent B       │  Agent C
│  ┌───────────┐  │  ┌──────────┐  │  ┌──────────┐
│  │ 6 Layers  │  │  │ 6 Layers │  │  │ 6 Layers │
│  └───────────┘  │  └──────────┘  │  └──────────┘
│  Own memory     │  Own memory    │  Own memory
└─────────────────────────────────────────┘
         ↕ shared via registry ↕
```

Each agent maintains its own 6-layer memory (via GENESIS/RECALL). HIVEMIND adds:
- A **shared registry** at the workspace level
- **Ownership metadata** per memory artifact
- **Sync events** when any agent modifies shared knowledge
- **Conflict resolution** when writes collide

## Multi-Agent Patterns Supported

| Pattern | Example | Sync Strategy |
|---------|---------|---------------|
| Conductor + Workers | Claude Code Architect + Builder/Tester subagents | Conductor owns truth, workers propose |
| Peer Swarm | Multiple OpenClaw agents collaborating | Last-write-wins with conflict log |
| Mixed Runtime | Hermes + Claude Code + Paperclip | Registry as lingua franca |
| Human + Agents | Jon directs, agents execute | Human always wins conflicts |

## File Structure

```
forge-hivemind/
├── README.md                       # This file
├── SKILL.md                        # Orchestrator (entry point)
├── INSTALL_PROMPT.md               # Handoff prompt
├── manifest.json                   # Machine-readable contract
├── skills/
│   ├── registry-manager.md         # Shared memory registry
│   ├── consensus-engine.md         # PSZN-style disagreement resolution
│   ├── partition-router.md         # Domain ownership mapping
│   ├── sync-gateway.md             # Event-driven change propagation
│   ├── conflict-resolver.md        # Concurrent write handling
│   └── collective-learner.md       # Cross-agent pattern promotion
├── scripts/
│   ├── detect-runtime.sh           # Agent fingerprinting (shared)
│   ├── registry-init.sh            # Initialize shared registry
│   ├── sync-check.sh               # Verify sync state
│   └── conflict-report.sh          # Report unresolved conflicts
├── templates/
│   ├── REGISTRY.md                 # Shared registry template
│   ├── AGENT_MANIFEST.md           # Per-agent registration
│   ├── CONFLICT_LOG.md             # Conflict tracking
│   └── SYNC_EVENT.md               # Sync event template
├── docs/
│   └── ARCHITECTURE.md             # Design decisions
└── examples/
    ├── conductor-pattern.md        # Conductor + subagents
    └── peer-swarm.md               # Equal-peer collaboration
```

## Scoring

| Criterion | Weight | Score | Notes |
|-----------|--------|-------|-------|
| Universality | 25% | 8/10 | Requires shared filesystem access |
| Memory Completeness | 20% | 9/10 | Adds coordination to all 6 layers |
| Self-Healing | 20% | 8/10 | Conflict detection + resolution |
| Token Efficiency | 15% | 8/10 | Registry is small; sync is event-driven |
| Distributable | 10% | 9/10 | Self-contained, but needs multi-agent setup |
| Self-Improving | 10% | 10/10 | Collective learning is the core innovation |
| **Weighted Total** | | **8.55/10** | |

---

*"The code is a byproduct. The thing worth studying is the system that produced it." — Sigrid Jin*
