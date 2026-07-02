# FORGE RECALL — Amendment Block v2.1
# Research-Grounded Governance Hardening
# Date: July 2, 2026
# Status: ACTIVE

## PURPOSE
Implements contradiction + staleness detection with localized remediation:
- NEW skills/hygiene-linter.md — subject-grouped contradiction detection, expiry/uncompiled
  staleness passes, unit-level remediation queue (18x rule: never reorganize the store)
- NEW scripts/hygiene-lint.sh — mechanical candidate surfacing (subjects with >1 active
  unit, expired valid_until, uncompiled 30d+ captures)
- NEW templates/hygiene-report.md — human-approvable remediation queue format
- memory-unit template gains the same governance + hygiene fields as FORGE GENESIS
- SKILL.md sequence gains step 10 (hygiene pass, runs after lint-runner)
- Fills the gap lint-runner's CONTRADICTION CHECK specified but lint.sh never implemented

## GROUNDING
- arXiv:2604.16548 (LTM security survey) — Verifiable Memory Governance: five primitives,
  security anchored at STORAGE time, never retrofitted at retrieval
- arXiv:2606.24775 (12-system benchmark) — contradiction resolution tops out at 44.4 EM;
  stale stores "hallucinate the past"; localized maintenance ~18x cheaper than global reorg
- Full brief: neuralforge-memory-mastery/docs/memory-frontier-brief-2026-07.html

---

# FORGE RECALL — Amendment Block v2.0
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

# FORGE RECALL — Amendment Block v1.1
# Voice + Vision Memory Extensions
# Date: April 8, 2026
# Status: ACTIVE

## PURPOSE
Adds OPTIONAL voice and vision capture sub-skills to FORGE RECALL.
These extend Layer 2 (CAPTURE), Layer 4 (DURABLE), and Layer 6 (RECALL)
without modifying any existing sub-skill files.

## AMENDED SEQUENCE (additions to SKILL.md step 9)
```
After step 9 (index-builder):
10. IF Gemini API key detected OR voice-memory requested:
    → Run `skills/voice-memory.md` → creates .forge/voice/ + voice profile
11. IF voice-memory active AND vision requested:
    → Run `skills/vision-memory.md` → creates .forge/vision/ + extends config
```

## AMENDED AGENT DETECTION (additions)
```
Check for voice/vision capability:
if env GEMINI_API_KEY set    → voice_capable=true
if env GOOGLE_AI_KEY set     → voice_capable=true
if .forge/voice/config.md    → voice_capable=true
else                         → voice_capable=false (skip voice/vision)
```

## AMENDED OUTPUT FILES
```
.forge/voice/                    # Voice session config + metadata
life/resources/voice-profiles/   # PARA: personality configs (human-owned)
.forge/vision/                   # Vision config + snapshot descriptions
```

## AMENDED SCANNING (memory-scanner additions)
When scanning existing systems, also check for:
- `.forge/voice/` → Voice memory layer (extension)
- `.forge/vision/` → Vision memory layer (extension)
- `life/resources/voice-profiles/` → Personality storage
- `GEMINI_API_KEY` or `GOOGLE_AI_KEY` environment variables

## DEPENDENCY CHAIN
```
6-layer base (required) → voice-memory (optional) → vision-memory (optional)
```
Vision requires voice. Voice requires base. Base works alone.

## AMENDED SUB-SKILL LIST
Original: memory-scanner, layer-mapper, gap-filler, lint-runner, hook-installer, index-builder
Added:    voice-memory (optional), vision-memory (optional)

## SCORING IMPACT
- "Voice/personality memory integrated" gap: ⚠️ PARTIAL → ✅ SOLVED
- Self-Improving score: 7/10 → 8/10 (voice tonal data enriches compilation)
- Weighted total: 8.90 → 9.05 (with voice+vision active)

## RULES
1. Voice/vision sub-skills are ALWAYS optional — never block core install
2. If Flash Live unavailable, system degrades to text-only (no error)
3. No raw audio or images stored — text descriptions only
4. Voice profiles live in PARA (human-owned, agent-readable)
5. Amendment is append-only — original SKILL.md unchanged

---

# FORGE RECALL — Amendment Block v1.2
# Memory Engineering Meta-Layer
# Date: April 9, 2026
# Status: ACTIVE

## PURPOSE
Adds Layer 7 (MEMORY ENGINEERING) — a meta-layer governing how memory
flows through all 6 base layers. Introduces memory unit formalization,
progressive disclosure, recursive skill improvement, optional semantic
retrieval via vector DB, self-bootstrapping, and compaction with externalization.

## NEW FILES
- `skills/memory-engineer.md` — shared sub-skill (same file in all 3 packages)
- `templates/memory-unit.md` — atomic memory format template

## AMENDED SEQUENCE (additions after voice/vision steps)
```
After step 11 (vision-memory) or after step 9 (index-builder) if no voice:
12. IF memory-engineer requested OR vector DB credentials detected:
    → Run skills/memory-engineer.md SELF-BOOTSTRAP (Component E)
    → Scaffold .forge/memory-engineer/ directory
    → Run COMPONENT A: formalize memory units in existing logs
    → Run COMPONENT B: audit all skills for progressive disclosure
    → Run COMPONENT C: wire recursive improvement loop
    → Run COMPONENT D: connect vector DB (if available)
    → Run COMPONENT F: configure compaction-with-externalization
```

## AMENDED DEPENDENCY CHAIN
```
6-layer base (required)
  → voice-memory (optional)
    → vision-memory (optional)
  → memory-engineer (optional, independent of voice/vision)
    → vector-db (optional, requires memory-engineer)
```

## DEGRADATION MODES
```
FULL:     Vector DB + all components → semantic retrieval + scoring
STANDARD: No vector DB → file search + memory units + disclosure + improvement
MINIMAL:  No shell → memory unit formatting + progressive disclosure only
```

## ROUTING
memory-engineer.md exists in ALL THREE packages (RECALL, GENESIS, HIVEMIND).
Each orchestrator's SKILL.md references it at the appropriate step.
The sub-skill's ROUTING section defines per-orchestrator entry points.

## SCORING IMPACT
- Universality: +0 (same runtime support)
- Memory Completeness: 10/10 → 10/10 (Layer 7 is meta, not a new base layer)
- Self-Healing: 8/10 → 9/10 (recursive improvement + error tracking)
- Token Efficiency: 9/10 → 10/10 (progressive disclosure enforced)
- Self-Improving: 8/10 → 10/10 (recursive skill improvement is the core gain)
- Weighted total with all extensions: 9.05 → 9.40

## RULES
1. memory-engineer is OPTIONAL — system works without it
2. Append-only — no existing files modified
3. All components degrade gracefully
4. Vector DB credentials never in skill files (env vars only)
5. Human approval required for skill updates via recursive improvement
