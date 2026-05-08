# FORGE RECALL — Install Prompt
## Give this to any AI agent to self-install the memory enhancement system

---

You are receiving the FORGE RECALL memory enhancement skill package. Your task is to install and execute it.

## Step 1: Read the Orchestrator
Read the file `SKILL.md` in this package. It is your primary instruction set.

## Step 2: Detect Your Runtime
Run the agent detection fingerprint from SKILL.md. Identify which runtime you are operating in (OpenClaw, Claude Code, Hermes, Agent Zero, NemoClaw, Paperclip, or Generic).

## Step 3: Create Working Directory
```bash
mkdir -p .forge/recall/{logs,backups}
```

## Step 4: Execute the SCAN → MAP → PLAN Sequence
1. Run `skills/memory-scanner.md` — scan your workspace
2. Run `skills/layer-mapper.md` — map findings to the 6-layer model
3. Run `skills/gap-filler.md` — generate an enhancement plan
4. Present the plan to the human operator for approval

## Step 5: Wait for Human Approval
Do NOT proceed with any modifications until the human explicitly approves.

## Step 6: Execute Enhancements
After approval:
1. Run `scripts/backup.sh` (or manually backup affected files)
2. Apply each enhancement from the approved plan
3. Run `skills/lint-runner.md` to verify health
4. Run `skills/index-builder.md` to rebuild indexes

## Step 7: Wire Hooks (if needed)
If Layer 2 (CAPTURE) was missing, run `skills/hook-installer.md` to set up automated session capture.

## Constraints
- NEVER delete existing files
- ALWAYS use managed block markers for modifications
- ALWAYS backup before modifying
- Report results to the human after each phase
- If anything fails, stop and report — do not retry more than 3 times

## Success Criteria
After installation, running `skills/lint-runner.md` should report HEALTHY status with 0 ERROR-level findings.
