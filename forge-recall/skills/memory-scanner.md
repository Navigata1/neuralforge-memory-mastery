# memory-scanner
# Sub-skill of FORGE RECALL
# Purpose: Scan agent workspace for existing memory artifacts

## INPUT
- `runtime`: detected agent runtime (from orchestrator)
- `workspace_root`: path to agent workspace

## PROCEDURE
1. List all files in workspace root (depth 2)
2. Check for known memory patterns per runtime:
   - MEMORY.md, AGENTS.md, agents.md → Layer 1 (ROUTING)
   - hooks/, .claude/hooks/, session-logs/ → Layer 2 (CAPTURE)
   - wiki/, knowledge/, compiled/ → Layer 3 (COMPILE)
   - life/, para/, areas/, projects/, resources/ → Layer 4 (DURABLE)
   - *.md with [[backlinks]], graph.json → Layer 5 (GRAPH)
   - .gigabrain/, recall/, pre-prompt/ → Layer 6 (RECALL)
3. Check for config files: CLAUDE.md, .openclaw/config, hermes.config
4. Check for scripts: compile.sh, flush.sh, preflight.sh
5. Check for templates: daily-note templates, concept templates
6. Record file sizes, last-modified dates, line counts

## OUTPUT → `scan-report.md`
```markdown
# Memory Scan Report
- Runtime: {detected}
- Workspace: {path}
- Scan Date: {ISO-8601}
- Files Found: {count}

## Detected Memory Artifacts
| File/Dir | Layer | Type | Size | Last Modified | Health |
|----------|-------|------|------|---------------|--------|
| ...      | ...   | ...  | ...  | ...           | ...    |

## Detected Configurations
- [ ] Hooks configured
- [ ] Compilation pipeline present
- [ ] Linting scheduled
- [ ] Index files present
- [ ] PARA structure exists

## Raw File Tree (depth 2)
{tree output}
```

## RULES
- Read-only operation — never modify files during scan
- Skip node_modules/, .git/, dist/, build/
- Report unknown patterns as "UNRECOGNIZED" for human review
- Max scan depth: 3 levels (performance guard)
