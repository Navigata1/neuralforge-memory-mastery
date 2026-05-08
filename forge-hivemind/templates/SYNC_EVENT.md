# Sync Event: {EVENT_ID}
- **Agent**: {source agent-id}
- **Time**: {ISO-8601}
- **Type**: {CREATE|UPDATE|DELETE|PROMOTE|CONFLICT_RESOLVED}
- **Domain**: {affected domain}
- **Target**: {file path modified}
- **Status**: {PENDING|PROCESSED|CONFLICT}

## Change Summary
{One paragraph describing what changed and why}

## Diff
- **Before**: {previous value, or "new" for creates}
- **After**: {new value, or "removed" for deletes}

## Partition Check
- Domain owner: {agent-id}
- Source is owner: {yes|no}
- If no → reclassified as: PROPOSAL

## Processing Log
| Agent | Processed At | Action | Result |
|-------|-------------|--------|--------|
| {id} | {timestamp} | {MERGED|SKIPPED|CONFLICTED} | {notes} |
