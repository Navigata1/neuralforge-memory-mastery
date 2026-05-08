# partition-router
# Sub-skill of FORGE HIVEMIND
# Purpose: Map memory domain ownership across agents (Bellman pointer pattern)

## INPUT
- `.hivemind/REGISTRY.md`: registered agents
- Agent capabilities and roles

## CONCEPT
Each agent OWNS certain knowledge domains. Ownership means:
- **Write authority**: only the owner can modify that domain's wiki entries
- **Propose access**: non-owners can suggest changes (routed through owner)
- **Read access**: all agents can read all domains

This follows Bellman's pointer pattern — agents hold pointers to shared knowledge,
but only the owner holds the write pointer.

## PARTITIONING STRATEGIES

### Strategy 1: Role-Based (Default for Conductor pattern)
```
Conductor → owns: architecture, decisions, strategy, standards
Builder   → owns: implementation, code, dependencies, configs
Tester    → owns: tests, quality, bugs, performance
Data      → owns: schemas, migrations, data models, queries
```

### Strategy 2: Domain-Based (For specialized agents)
```
Agent-Frontend → owns: UI, components, styles, accessibility
Agent-Backend  → owns: API, services, auth, database
Agent-DevOps   → owns: infrastructure, CI/CD, monitoring, deploy
```

### Strategy 3: Flat (For peer swarms)
```
All agents → equal write access to all domains
Conflicts resolved by: last-write-wins + conflict log
```

## PARTITION MAP FORMAT → `.hivemind/partition-map.md`
```markdown
# Partition Map
- Strategy: {ROLE|DOMAIN|FLAT}
- Last updated: {ISO-8601}

| Domain | Owner Agent | Read Access | Propose Access |
|--------|------------|-------------|----------------|
| {domain} | {agent-id} | ALL | ALL |
```

## PROCEDURE
1. Read REGISTRY.md for agent list and roles
2. Determine strategy based on agent count and roles:
   - 1 CONDUCTOR + workers → Role-Based
   - All peers → Flat (or Domain-Based if specialized)
3. Assign initial partitions
4. Write partition-map.md
5. Update each agent's manifest with owned domains
6. Human reviews and approves partition map

## RULES
- Every domain MUST have exactly one owner (no orphan domains)
- Conductor can reassign ownership (with human approval)
- New domains default to Conductor's ownership
- Partition changes generate sync events for all agents
- Flat strategy still logs all writes for conflict detection
