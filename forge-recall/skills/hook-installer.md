# hook-installer
# Sub-skill of FORGE RECALL
# Purpose: Wire automated capture hooks for Layer 2 (CAPTURE)

## INPUT
- `runtime`: detected agent runtime
- `workspace_root`: path to agent workspace

## HOOK STRATEGIES BY RUNTIME

### Claude Code
```
Location: .claude/hooks/
Files to create:
  - session-start.sh  → loads MEMORY.md + index into context
  - pre-compact.sh    → sends transcript to compile pipeline
  - session-end.sh    → captures session summary to daily log
Hook config: Add to CLAUDE.md managed block
```

### OpenClaw
```
Location: .openclaw/hooks/ or events/
Files to create:
  - on-session-start.md  → read MEMORY.md pointer
  - on-context-loss.md   → flush session to daily log
  - on-session-end.md    → trigger compilation
Hook config: Add to .openclaw/config.yml
```

### Hermes
```
Location: .hermes/plugins/ or hooks/
Files to create:
  - start-hook.js    → inject recall context
  - compact-hook.js  → preserve session state
  - end-hook.js      → write daily log
Hook config: Add to hermes.config
```

### Generic (markdown-only)
```
Location: .forge/hooks/
Files to create:
  - SESSION_START.md   → checklist for manual recall loading
  - SESSION_END.md     → template for manual session capture
  - COMPILE.md         → instructions for manual compilation
Note: No automation — provides templates for manual workflow
```

## CAPTURE FORMAT
All hooks write to: `memory/logs/{YYYY-MM-DD}.md`
```markdown
## Session: {timestamp}
### Context
- Runtime: {runtime}
- Duration: {estimated}
### Summary
{LLM-generated or manual summary}
### Key Decisions
- {decision_1}
### New Knowledge
- {fact_1}
### Files Modified
- {path_1}
### Open Questions
- {question_1}
```

## OUTPUT
- Hook files created in runtime-appropriate location
- Config updated with managed block markers
- Verification: hooks fire on next session cycle

## RULES
- Non-destructive: append to existing hook configs
- Use managed block markers for all additions
- Test hooks with dry-run before live activation
- Generic mode is always available as fallback
- Never overwrite existing hooks — extend them
