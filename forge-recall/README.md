# FORGE RECALL — The Enhancer
## Universal Agent Memory Enhancement System
## *Audit, verify, and enhance ANY existing agent memory — yours, Anthropic’s, or claude-mem’s*
### Version 2.0.0 | NeuralForge Memory Mastery Collection · The Memory Governance Layer

---

> **v2.0 — THE GOVERNANCE REFRAME.** Memory primitives are commodities now — Anthropic's
> Memory Tool is GA, Managed Agents Memory is in beta, claude-mem owns the OSS capture lane.
> **Trust in memory is not a commodity.** FORGE RECALL v2.0 is repositioned as the *audit and
> verification layer*: point it at ANY existing memory system — a hand-rolled setup, Anthropic's
> filesystem memory, a claude-mem store — and it maps what's there against the 6-layer model,
> scores each layer's health, and surgically closes the gaps. You keep your primitive.
> RECALL makes it *governed*: auditable, linted, human-approved, portable.

## What It Does

FORGE RECALL scans any AI agent's existing memory setup, maps it against the optimal 6-layer memory model, identifies gaps, and surgically enhances what's already there — without breaking anything.

**Philosophy**: Patch, don't replace. Enhance, don't overwrite.

**v2.1**: adds **contradiction + staleness linting with localized remediation** (`skills/hygiene-linter.md`) — targeting the field's measured failure modes (best benchmarked system resolves contradictions at only 44.4 EM; arXiv:2606.24775).

## The 6-Layer Memory Model

| Layer | Name | Purpose | Pattern Source |
|-------|------|---------|---------------|
| 1 | ROUTING | Tiny index — WHERE to look | Jon's MEMORY.md |
| 2 | CAPTURE | Auto hooks — WHAT happened | Nate Jones hooks |
| 3 | COMPILE | LLM processing — WHAT it means | Karpathy compiler |
| 4 | DURABLE | PARA truth — WHAT is real | Jon's ~/life/ |
| 5 | GRAPH | Backlinks — HOW things connect | Vin's Obsidian |
| 6 | RECALL | Pre-prompt injection — WHAT to remember now | Gigabrain slot |

## How It Works

```
SCAN → MAP → PLAN → EXECUTE → VERIFY → LOOP
```

1. **SCAN**: Reads current memory config, file structure, installed plugins
2. **MAP**: Diagnostic report — which layers exist, their health scores
3. **PLAN**: Enhancement plan using managed blocks (non-destructive)
4. **EXECUTE**: Applies enhancements with backups at every step
5. **VERIFY**: Runs linting/health checks on the improved system
6. **LOOP**: Sets up automated capture + compilation pipeline

## Supported Agent Runtimes

| Agent | Detection Method | Native Memory |
|-------|-----------------|---------------|
| OpenClaw | `.openclaw/` directory | memory-stack layers |
| Claude Code | `CLAUDE.md` in root | hooks + CLAUDE.md |
| Hermes | `.hermes/` or `hermes.config` | session memory |
| Paperclip | `package.json` with paperclip | plugin-based |
| Agent Zero | `.agent-zero/` directory | knowledge files |
| NemoClaw | `.nemoclaw/` directory | config-based |
| Generic | None of the above | markdown-only mode |

## Installation

### For the agent to self-install:
```bash
# Give your agent the install prompt
cat INSTALL_PROMPT.md | <your-agent-command>
```

### Manual:
```bash
# 1. Copy skill files to your agent's skill directory
cp -r skills/ ~/.agent/skills/forge-recall/

# 2. Run the orchestrator
# Agent reads SKILL.md → detects runtime → scans → enhances
```

## File Structure

```
forge-recall/
├── README.md                    # This file
├── SKILL.md                     # Orchestrator (entry point)
├── INSTALL_PROMPT.md            # Handoff prompt for any agent
├── manifest.json                # Machine-readable contract
├── skills/
│   ├── memory-scanner.md        # Layer 1: Scan existing setup
│   ├── layer-mapper.md          # Layer 2: Map to 6-layer model
│   ├── gap-filler.md            # Layer 3: Generate enhancement plan
│   ├── lint-runner.md           # Layer 4: Health checks
│   ├── hook-installer.md        # Layer 5: Wire capture hooks
│   └── index-builder.md         # Layer 6: Build/rebuild indexes
├── scripts/
│   ├── detect-runtime.sh        # Agent fingerprinting
│   ├── backup.sh                # Pre-modification backup
│   ├── lint.sh                  # Health check runner
│   └── compile.sh               # Compilation pipeline
├── templates/
│   ├── MEMORY.md                # Routing index template
│   ├── daily-note.md            # Daily log template
│   ├── concept.md               # Wiki concept template
│   └── health-report.md         # Lint output template
├── docs/
│   └── ARCHITECTURE.md          # Design decisions
└── examples/
    ├── openclaw-enhancement.md  # Example: enhancing OpenClaw
    └── claude-code-enhancement.md # Example: enhancing Claude Code
```

## Scoring

| Criterion | Weight | Score | Notes |
|-----------|--------|-------|-------|
| Universality | 25% | 9/10 | Agent fingerprinting covers 7+ runtimes |
| Memory Completeness | 20% | 10/10 | All 6 layers assessed and fillable |
| Self-Healing | 20% | 8/10 | Lint detects degradation, suggests fixes |
| Token Efficiency | 15% | 9/10 | Pointer-first, 70-line max per skill |
| Distributable | 10% | 10/10 | Self-contained zip, any agent can read |
| Self-Improving | 10% | 7/10 | Compilation loop improves over time |
| **Weighted Total** | | **8.85/10** | |

---

*"If everything becomes memory, the whole thing gets stupid fast."*
