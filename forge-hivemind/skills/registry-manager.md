# registry-manager
# Sub-skill of FORGE HIVEMIND
# Purpose: Create and maintain the shared memory registry

## INPUT
- `workspace_root`: shared workspace path
- `initializing_agent`: the agent creating the hivemind

## PROCEDURE

### Phase 1: Initialize Registry
1. Create `.hivemind/` directory structure:
   - `.hivemind/agents/` — per-agent manifests
   - `.hivemind/sync/events.log` — append-only event log
   - `.hivemind/sync/pending/` — unprocessed sync events
   - `.hivemind/conflicts/active/` — unresolved conflicts
   - `.hivemind/conflicts/resolved/` — resolution history
   - `.hivemind/collective/` — shared learning

2. Create `REGISTRY.md` from template:
   - Hivemind ID (UUID or timestamp-based)
   - Creation date
   - Conductor agent ID
   - Registered agents list (starts with initializer)

### Phase 2: Register First Agent
1. Detect initializing agent's runtime
2. Create agent manifest at `.hivemind/agents/{agent-id}.md`:
   - Agent ID (runtime-name + timestamp hash)
   - Runtime type
   - Role (CONDUCTOR by default for first agent)
   - Memory location (path to agent's 6-layer root)
   - Owned domains (defaults to all until partitioned)
   - Capabilities (hooks? shell? compile?)

### Phase 3: Add Subsequent Agents
For each new agent joining the hivemind:
1. Agent reads `.hivemind/REGISTRY.md` to discover the hivemind
2. Agent creates its own manifest in `.hivemind/agents/`
3. Conductor approves the registration (human confirms)
4. REGISTRY.md updated with new agent entry

## REGISTRY FORMAT → `.hivemind/REGISTRY.md`
```markdown
# HIVEMIND REGISTRY
- ID: {hivemind-id}
- Created: {ISO-8601}
- Conductor: {agent-id}
- Agents: {count}
- Last sync: {ISO-8601}

## Registered Agents
| Agent ID | Runtime | Role | Domains | Status |
|----------|---------|------|---------|--------|
| {id}     | {type}  | {role} | {list} | ACTIVE |
```

## RULES
- Only one REGISTRY.md per workspace
- Agent IDs must be unique and immutable
- Conductor registration is automatic (first agent)
- All subsequent registrations require human approval
- Registry is append-only for agent entries (never remove, mark INACTIVE)
