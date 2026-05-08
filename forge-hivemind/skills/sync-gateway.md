# sync-gateway
# Sub-skill of FORGE HIVEMIND
# Purpose: Event-driven change propagation between agents (ClawHip pattern)

## INPUT
- `.hivemind/REGISTRY.md`: registered agents
- `.hivemind/sync/pending/`: unprocessed sync events

## CONCEPT
Inspired by ClawHip gateway — monitors for changes and routes them to
appropriate agents. File-based events replace network calls. No polling needed
when combined with session-start hooks.

## SYNC EVENT LIFECYCLE
```
1. EMIT:    Agent modifies own memory → writes event to sync/pending/
2. DETECT:  Other agents check pending/ at session start (via hook)
3. ROUTE:   Event examined — does it affect this agent's domains?
4. MERGE:   If relevant, merge into agent's local memory
5. CONFIRM: Mark event as processed in events.log
6. CLEAN:   Processed events moved from pending/ to events.log
```

## SYNC EVENT FORMAT → `.hivemind/sync/pending/{timestamp}-{agent-id}.md`
```markdown
# Sync Event
- ID: {timestamp}-{agent-id}
- Agent: {source agent-id}
- Time: {ISO-8601}
- Type: {CREATE|UPDATE|DELETE|PROMOTE}
- Domain: {affected domain}
- Target: {file path modified}

## Change Summary
{One paragraph describing what changed}

## Diff
- Before: {previous value or "new"}
- After: {new value}

## Partition Check
- Owner of domain: {agent-id}
- Is source the owner? {yes|no}
- If no: route to owner for approval
```

## HOOK INTEGRATION

### Session Start (added to each agent's hooks)
```bash
# Check for pending sync events
PENDING=$(find .hivemind/sync/pending/ -name "*.md" 2>/dev/null | wc -l)
if [ "$PENDING" -gt 0 ]; then
  echo "HIVEMIND: $PENDING pending sync event(s)"
  echo "Review: .hivemind/sync/pending/"
fi
```

### After Memory Write (added to compile pipeline)
```bash
# Emit sync event after any wiki/concept modification
EVENT_ID="$(date +%s)-${AGENT_ID}"
# Write sync event to .hivemind/sync/pending/
```

## EVENT LOG → `.hivemind/sync/events.log`
```
{ISO-8601} | {event-id} | {agent} | {type} | {domain} | {status}
```

## RULES
- Sync events are append-only — never edit or delete pending events
- Each event processed exactly once (idempotency via event ID)
- Non-owner writes become PROPOSALS, not direct merges
- Sync check runs at session start — agents that run rarely may lag
- Events older than 30 days auto-archive (not deleted)
- Max pending events before warning: 50 (suggests manual intervention)
