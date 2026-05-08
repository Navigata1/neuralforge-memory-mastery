# Conflict: {CONFLICT_ID}
- **Detected**: {ISO-8601}
- **Status**: {ACTIVE|RESOLVED|COEXISTING}
- **Type**: {SAME_CONCEPT|STRUCTURAL|OWNERSHIP_VIOLATION|DELETION_CONFLICT}
- **Concept**: {affected concept name}
- **Domain**: {affected domain}

## Claim A
- **Agent**: {agent-id}
- **Value**: {the claim or content}
- **Source**: {file path}
- **Evidence**: {session count} sessions, {source count} sources
- **Timestamp**: {ISO-8601}

## Claim B
- **Agent**: {agent-id}
- **Value**: {the claim or content}
- **Source**: {file path}
- **Evidence**: {session count} sessions, {source count} sources
- **Timestamp**: {ISO-8601}

## Resolution
- **Method**: {AUTHORITY|EVIDENCE|CROSS_VERIFY|HUMAN|PENDING}
- **Winner**: {A|B|MERGED|PENDING}
- **Resolved By**: {agent-id or "human"}
- **Resolved At**: {ISO-8601 or "pending"}
- **Rationale**: {explanation of why this resolution was chosen}

## Sync
- Resolution propagated: {yes|no|pending}
- Agents notified: {agent-id list}
