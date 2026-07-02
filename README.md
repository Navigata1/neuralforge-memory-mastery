# NeuralForge Memory Mastery
## The Memory Governance Layer — Trust, Verification, and Portability for Agent Memory
### v2.0 | By Island Dev Crew LLC | NeuralForge.FM

---

> *"Memory primitives are commodities now. Trust in memory is the frontier."*

---

## The v2.0 Thesis

In ten weeks of 2026, agent memory stopped being a DIY problem. Anthropic shipped a
generally-available Memory Tool, filesystem-backed Managed Agents Memory, and the
self-improving Dreaming layer. claude-mem became the default open-source capture engine.
**The raw "how do we persist memory" question is solved at the primitive layer.**

What no primitive provides — and what this collection is built for — is the layer above:

- **Memory governance** — role separation, human-owned truth, audit trails, lint gates
- **Trust-scored memory** — is what's stored actually *true*, and how much should an agent trust it?
- **Cross-family memory consensus** — memory that travels across vendors instead of resetting per ecosystem

Every major memory solution is locked to its ecosystem. Claude's memory doesn't travel to
GPT, Gemini, or Cursor — and no vendor will ever verify memory *against* its competitors.
A neutral governance layer is the only credible place for that to live. **This is that layer.**

## What Is This?

Three distributable skill packages that give **any AI agent** — OpenClaw, Claude Code, Hermes, Agent Zero, Paperclip, NemoClaw, or anything that reads markdown — a complete *governed* memory system, wrapped around whatever storage primitive is already present.

No vendor lock-in. No vector DB required. No external APIs needed. Just markdown files, shell scripts, and a 6-layer architecture that scales from a single agent to a multi-agent swarm.

## The Three Skills (v2.0 roles)

| Skill | v2.0 Role | When To Use |
|-------|-----------|-------------|
| [**FORGE RECALL**](./forge-recall/) | **Audit + verify** any existing memory system — native, Anthropic's, claude-mem's — against the 6-layer trust rubric, then close the gaps | Agent already has some memory |
| [**FORGE GENESIS**](./forge-genesis/) | **Stand up a governed memory layer** that wraps whatever primitive is present | New agent, no memory system |
| [**FORGE HIVEMIND**](./forge-hivemind/) | **Cross-vendor, cross-family memory consensus** with a trust trail on every shared unit | 2+ agents sharing knowledge |

```
         ┌─────────────────────┐
         │   New Agent Setup?   │
         └──────────┬──────────┘
                    │
         ┌──────────┴──────────┐
         │                      │
   YES ──┤                      ├── NO
         │                      │
  ┌──────▼───────┐    ┌────────▼────────┐
  │ FORGE GENESIS │    │  FORGE RECALL   │
  │ (Build)       │    │  (Enhance)      │
  └──────┬───────┘    └────────┬────────┘
         └──────────┬──────────┘
                    │
         ┌──────────▼──────────┐
         │  Multiple agents?   │
         └──────────┬──────────┘
                    │
              YES ──┤── NO → ✅ Done
                    │
         ┌──────────▼──────────┐
         │  FORGE HIVEMIND     │
         │  (Coordinate)       │
         └─────────────────────┘
```

## The 6-Layer Memory Model

Every skill builds on the same unified model — synthesized from 7 source systems:

| Layer | Name | Purpose | Inspired By |
|-------|------|---------|-------------|
| 1 | **ROUTING** | WHERE to look — tiny index, not a warehouse | Jon's MEMORY.md |
| 2 | **CAPTURE** | WHAT happened — automated session hooks | Nate Jones' hooks |
| 3 | **COMPILE** | WHAT it means — LLM-powered knowledge extraction | Karpathy's compiler |
| 4 | **DURABLE** | WHAT is real — PARA structure, human-owned truth | Jon's ~/life/ |
| 5 | **GRAPH** | HOW things connect — backlinks and relationships | Vin's Obsidian |
| 6 | **RECALL** | WHAT to remember now — hot cache, pre-prompt injection | Gigabrain slot |

Plus **Layer 7: Memory Engineering** (optional meta-layer for power users):
- Memory unit formalization with retrieval scoring
- Progressive disclosure for token efficiency
- Recursive skill improvement loops
- Optional vector DB semantic search (Pinecone/ChromaDB)
- Self-bootstrapping dependency installation
- Compaction with externalization (zero information loss)

## Optional Extensions

| Extension | What It Adds | Requires |
|-----------|-------------|----------|
| **Voice Memory** | Tonal capture, personality profiles via Gemini 3.1 Flash Live | Gemini API key |
| **Vision Memory** | Screen/webcam context capture as text descriptions | Voice Memory active |
| **Memory Engineer** | Formalized memory units, semantic retrieval, self-improvement | Base 6 layers |

All extensions are self-assembling — they detect available capabilities and wire themselves in. If dependencies aren't available, the system degrades gracefully to the next level down.

## Quick Start

### For any agent:
```bash
# 1. Download the skill package you need
# 2. Give your agent the install prompt:
cat forge-genesis/INSTALL_PROMPT.md | <your-agent-command>
```

### For Claude Code:
```bash
# Copy skill to your project
cp -r forge-genesis/ ~/.claude/skills/forge-genesis/
# Claude Code reads SKILL.md and self-installs
```

### For OpenClaw:
```bash
# Copy to OpenClaw skills directory
cp -r forge-genesis/ ~/.openclaw/skills/forge-genesis/
```

## Supported Agent Runtimes

| Agent | Detection | Hook Strategy |
|-------|-----------|---------------|
| OpenClaw | `.openclaw/` directory | Event hooks |
| Claude Code | `CLAUDE.md` in root | Shell hooks |
| Hermes | `.hermes/` or `hermes.config` | Plugin hooks |
| Paperclip | `package.json` with paperclip | Node.js events |
| Agent Zero | `.agent-zero/` directory | Config-based |
| NemoClaw | `.nemoclaw/` directory | Event-driven |
| Generic | None of the above | Manual checklists |

## Architecture Principles

- **Pointer-first** (Bellman's Law): Every skill file is a pointer, not a content dump. Max 70 lines.
- **Patch, don't replace**: Managed block markers protect human content. Non-destructive always.
- **Human controls truth**: PARA (Layer 4) is human-owned. Agents propose, humans approve.
- **Progressive disclosure**: Skills load name+description only (~50 tokens). Full content on demand.
- **Build your own skills**: The system teaches agents YOUR workflow, not generic patterns.

## Scoring

| Skill | Base | +Voice/Vision | +Memory Engineer | All Extensions |
|-------|------|---------------|-----------------|----------------|
| FORGE RECALL | 8.90 | 9.05 | 9.25 | **9.40** |
| FORGE GENESIS | 8.80 | 8.95 | 9.15 | **9.30** |
| FORGE HIVEMIND | 8.50 | 8.50 | 8.75 | **8.75** |

## Package Stats

| | RECALL | GENESIS | HIVEMIND | Total |
|--|--------|---------|----------|-------|
| Sub-skills | 9 | 9 | 7 | **25** |
| Scripts | 4 | 4 | 4 | **12** |
| Templates | 6 | 9 | 5 | **20** |
| Total files | 27 | 30 | 24 | **81** |

## Sources & Lineage

This system synthesizes research and practical implementations from:

| Source | Contribution |
|--------|-------------|
| Jon's OpenClaw Memory Stack | 6-layer role separation, PARA, non-destructive install |
| Andrej Karpathy | LLM knowledge base compiler pattern, linting/health checks |
| Nate B Jones | Hook-driven automatic capture, compounding loop |
| Internet Vin | Obsidian thinking-partner, custom commands, backlink graph |
| Craig (AI Fingerprint) | Voice/personality profiles, guardrails, stackable contexts |
| Bellman/OMX | Pointer architecture, anti-slop, ClawHip event routing |
| Richmond Alake (Andrew Ng) | Memory units, memory core, memory engineering discipline |
| Ross Mike | Recursive skill improvement, progressive disclosure, "build your own" |
| Jack Roberts | Pinecone vectorized memory, semantic search, cross-platform sharing |
| Alex Finn | Obsidian 4-layer system, mistake tracking, agent-shared workspace |
| MIT RLM Paper | Context virtualization, dependency graphs, externalized compaction |

## Shipped — v2.1 (research-grounded hardening)

| Delivered | Where | Grounding |
|-----------|-------|-----------|
| **VMG — the five governance primitives** (write authorization, provenance, scoped retrieval, rollback, verified forgetting) | `forge-genesis/skills/vmg-guardian.md` + `scripts/vmg-check.sh` + `templates/ACCESS.md` | arXiv:2604.16548 — "security anchored at storage time" |
| **Contradiction + staleness linting** with localized remediation (the 18× rule) | `forge-recall/skills/hygiene-linter.md` + `scripts/hygiene-lint.sh` | arXiv:2606.24775 — best system scores 44.4 EM on knowledge updates |
| **Governed memory-unit schema** — provenance, versioning, `subject`/`valid_until`/`superseded_by` | `templates/memory-unit.md` (Genesis + Recall) | both of the above |

📄 **[The Agent Memory Frontier — July 2026 research brief](./docs/memory-frontier-brief-2026-07.html)** — adversarially verified, arXiv-cited; the evidence behind v2.1 and the v2.x aim.

## Roadmap — v2.x

| Milestone | What it adds |
|-----------|--------------|
| **Lifecycle audit benchmark** | The full Write→Store→Retrieve→Execute→Share→Forget audit suite the security literature explicitly calls for — no existing benchmark covers it |
| **Forge Score** | A portable, quantified trust signal attached to individual memory units — provenance-weighted, verifiable by any runtime that can read markdown |
| **PSZN consensus** | Cross-family verification: the same memory unit checked by Claude + GPT + Gemini + DeepSeek before it earns trust; adjudicates the contradictions hygiene-linter escalates |
| **Hivemind poisoning defenses** | Write-auth + provenance enforcement + quarantine at the sync gateway — memory poisoning propagates through multi-agent exchange |
| **Experience abstraction** | COMPILE emits reusable skills/lessons, not just summaries (Storage → Reflection → Experience frontier) |
| **Primitive adapters** | First-class audit targets for Anthropic Memory Tool exports and claude-mem stores — govern what you already run |

*Convergence note: claude-mem independently arrived at the same progressive-disclosure token
math this collection specified (index-first ~50–100 tokens, detail-on-demand ~500–1000).
When independent teams converge on the same design under the same constraints, the pattern
is real.*

## License

MIT

---

*"Define everything as a pointer." — Bellman*
*"Don't experiment with your database. Experiment with techniques." — Richmond Alake*
*"Build your own skills. Don't download mine." — Ross Mike*
