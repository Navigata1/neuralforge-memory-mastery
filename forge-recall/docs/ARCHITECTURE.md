# FORGE RECALL — Architecture Decisions

## Design Philosophy

FORGE RECALL exists because no single memory system covers all 6 layers optimally. Jon's stack has the cleanest role separation but no compilation pipeline. Karpathy's system has the best compiler but no layer separation. Nate Jones has the best automation but is Claude Code-specific. FORGE RECALL bridges all of them.

## Why Pointer-First (Bellman's Law)

Every sub-skill reads from a file and writes to a file. The orchestrator passes file paths, never content. This ensures:
1. No context window pollution — the agent only loads what it needs
2. Infinite chainability — skills compose by passing paths
3. Agent-agnostic execution — any agent that reads markdown can run this
4. Auditability — every intermediate state is a file on disk

## Why Non-Destructive (Jon's Memory Stack Principle)

"Patch, don't replace" is the cardinal rule. Managed blocks with markers (`<!-- FORGE:RECALL:START -->` / `<!-- FORGE:RECALL:END -->`) ensure:
1. Human content is never overwritten
2. Automated content is clearly delineated
3. Rollbacks are surgical, not catastrophic
4. Multiple tools can coexist in the same file

## Why 6 Layers (Gap Analysis Result)

The gap analysis across all 7 source systems revealed that no system covers all concerns. The 6-layer model is the minimum viable set:
- Remove any layer and you lose a critical capability
- Add another layer and you create redundancy
- Each layer has exactly one responsibility

## Why Agent Detection via Fingerprinting

Agents evolve fast. Hardcoding agent-specific logic would break on every update. Instead, we fingerprint by checking for known artifacts (directories, config files, package entries) and degrade gracefully to generic markdown-only mode. This means FORGE RECALL works with agents that don't exist yet — as long as they can read files.

## Why Max 3 Retry Loops (Ralph Wigum Pattern)

From the OMX/ClawHip philosophy: if something fails 3 times, it's not a transient error — it's a structural problem that needs human attention. Infinite retries waste tokens and create noise. Three strikes, then escalate.

## Compilation Pipeline Design

Merged from Karpathy (external data compiler) and Nate Jones (internal data hooks):
```
Raw Input → Session Logs → Daily Summaries → Concept Extraction →
Wiki Articles → Index Update → Graph Linking → Linting →
Promotion to PARA (if durable) → Archive old daily notes
```

The key insight: the compilation step requires an LLM, but every other step is deterministic. The `compile.sh` script prepares input for any LLM — it doesn't depend on a specific provider.

## Scoring Rationale

| Criterion | Weight | Why This Weight |
|-----------|--------|-----------------|
| Universality | 25% | Primary value prop — works everywhere |
| Memory Completeness | 20% | Must cover all 6 layers |
| Self-Healing | 20% | Degradation is the default — must fight it |
| Token Efficiency | 15% | Pointer-first keeps costs down |
| Distributable | 10% | Must be shareable as a package |
| Self-Improving | 10% | Compounding loop is bonus, not requirement |
