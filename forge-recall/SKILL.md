# FORGE RECALL — Orchestrator
# Mode: Enhance existing memory systems
# Max: 70 lines (Bellman's Law)

## TRIGGER
Agent has existing memory setup that needs assessment and enhancement.

## SEQUENCE
1. Run `skills/memory-scanner.md` → outputs `scan-report.md`
2. Run `skills/layer-mapper.md` with scan-report → outputs `layer-map.md`
3. Run `skills/gap-filler.md` with layer-map → outputs `enhancement-plan.md`
4. Human approves plan (NEVER auto-execute destructive changes)
5. Run `scripts/backup.sh` → creates timestamped backup
6. Execute enhancements per `enhancement-plan.md`
7. Run `skills/lint-runner.md` → outputs `health-report.md`
8. Run `skills/hook-installer.md` if Layer 2 (CAPTURE) is missing
9. Run `skills/index-builder.md` if Layer 1 (ROUTING) is degraded
10. Run `scripts/hygiene-lint.sh` then `skills/hygiene-linter.md` → hygiene-report.md ★v2.1
    (contradiction + staleness detection, LOCALIZED remediation — arXiv:2606.24775)

## AGENT DETECTION
```
if exists .openclaw/        → runtime=openclaw
if exists CLAUDE.md         → runtime=claude-code
if exists .hermes/          → runtime=hermes
if exists .agent-zero/      → runtime=agent-zero
if exists .nemoclaw/        → runtime=nemoclaw
if package.json has paperclip → runtime=paperclip
else                        → runtime=generic
```

## POINTER CONTRACT
- Every sub-skill reads from file, writes to file
- No sub-skill exceeds 70 lines
- Orchestrator passes file paths, never content
- All outputs go to `.forge/recall/` directory

## OUTPUT FILES
```
.forge/recall/
├── scan-report.md          # What exists now
├── layer-map.md            # 6-layer assessment (scored)
├── enhancement-plan.md     # What to add/fix
├── health-report.md        # Post-enhancement lint
├── backups/                # Pre-modification snapshots
└── logs/                   # Execution audit trail
```

## HEALTH CHECKS (run via lint-runner)
- Orphan: files linked to nothing
- Stale: files untouched 30+ days
- Contradiction: conflicting facts across docs
- Gap: topics referenced but undocumented
- Broken: references to non-existent files
- Bloat: files exceeding pointer-size guidelines

## RULES
1. NEVER delete existing files — patch with managed blocks
2. ALWAYS backup before modification
3. ALWAYS detect runtime before any file operations
4. Human approval required before EXECUTE phase
5. If scan finds 6/6 layers healthy → report only, no changes
6. Managed blocks use markers: `<!-- FORGE:RECALL:START -->` / `<!-- FORGE:RECALL:END -->`
7. Max 3 retry loops (Ralph Wigum pattern) per sub-skill

## DEPENDENCIES
- Shell access for scripts/ (optional — degrades to markdown-only)
- File read/write access to agent workspace
- No external APIs required
