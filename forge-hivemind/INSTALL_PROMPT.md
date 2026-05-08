# FORGE HIVEMIND — Install Prompt
## Give this to any AI agent to set up multi-agent memory coordination

---

You are receiving the FORGE HIVEMIND multi-agent memory coordination skill package. Your task is to establish shared memory across multiple agents.

## Prerequisites
Before starting, verify:
- [ ] Each participating agent has a 6-layer memory system (via FORGE GENESIS or RECALL)
- [ ] All agents share filesystem access to the same workspace
- [ ] You know how many agents will participate and their roles

## Step 1: Read the Orchestrator
Read `SKILL.md` — it defines the full coordination protocol.

## Step 2: Initialize Registry
Run `skills/registry-manager.md`:
1. Create the `.hivemind/` directory structure
2. Create `REGISTRY.md` with your agent as CONDUCTOR
3. Register yourself as the first agent

## Step 3: Register Additional Agents
For each additional agent:
1. Share the workspace path with the agent
2. Agent reads `.hivemind/REGISTRY.md` to discover the hivemind
3. Agent creates its manifest in `.hivemind/agents/`
4. You (CONDUCTOR) approve the registration
5. Present registration to human for approval

## Step 4: Partition Domains
Run `skills/partition-router.md`:
1. Determine partitioning strategy (role-based, domain-based, or flat)
2. Assign knowledge domains to agents
3. Write partition map
4. Get human approval

## Step 5: Wire Sync
Run `skills/sync-gateway.md`:
1. Add sync-check to each agent's session-start hook
2. Add sync-emit to each agent's compile pipeline
3. Verify all agents can read/write to `.hivemind/sync/`

## Step 6: Configure Conflict Resolution
Run `skills/conflict-resolver.md`:
1. Set merge strategy (conductor-wins, last-write-wins, merge-both)
2. Configure escalation path to human
3. Test with a simulated conflict

## Step 7: Enable Collective Learning
Run `skills/collective-learner.md`:
1. Set up cross-agent pattern scanning
2. Configure promotion thresholds
3. Create initial collective files

## Step 8: Verify
Confirm:
- [ ] All agents appear in REGISTRY.md
- [ ] Partition map assigns all domains
- [ ] Sync events propagate between agents
- [ ] Conflict resolution has a clear human escalation path
- [ ] Collective learning files exist

## Constraints
- Human must approve all registrations and partitions
- Sync is file-based — no network calls required
- Conflicts always have a human escalation path
- Max 3 auto-resolution attempts before human review
- Collective patterns require 3+ independent agent observations
