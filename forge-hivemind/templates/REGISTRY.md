# HIVEMIND REGISTRY
- **ID**: {hivemind-id}
- **Created**: {ISO-8601}
- **Conductor**: {agent-id}
- **Agents**: {count}
- **Last Sync**: {ISO-8601}
- **Merge Strategy**: {conductor-wins|last-write-wins|merge-both}

<!-- FORGE:HIVEMIND:REGISTRY:START -->

## Registered Agents
| Agent ID | Runtime | Role | Domains | Status |
|----------|---------|------|---------|--------|
| {agent-id} | {runtime} | {CONDUCTOR|WORKER|PEER|OBSERVER} | {domains} | {ACTIVE|INACTIVE} |

## Partition Map
| Domain | Owner | Read | Propose |
|--------|-------|------|---------|
| {domain} | {agent-id} | ALL | ALL |

## System Health
- Pending sync events: {N}
- Active conflicts: {N}
- Collective patterns: {N}
- Last health check: {ISO-8601}

<!-- FORGE:HIVEMIND:REGISTRY:END -->

## Rules
1. One CONDUCTOR per hivemind (can be reassigned with human approval)
2. All registrations require human approval
3. Agent IDs are immutable once registered
4. Inactive agents remain in registry for audit trail
5. Partition changes require conductor + human approval
