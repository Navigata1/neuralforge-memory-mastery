#!/bin/bash
# registry-init.sh — Initialize shared hivemind registry
# Usage: ./registry-init.sh [workspace_root] [agent_id] [agent_runtime]

WORKSPACE="${1:-.}"
AGENT_ID="${2:-agent-$(date +%s)}"
AGENT_RUNTIME="${3:-generic}"
TIMESTAMP=$(date -Iseconds)
HIVEMIND_DIR="$WORKSPACE/.hivemind"

echo "=== FORGE HIVEMIND: Registry Init ==="

# Pre-flight: check for existing hivemind
if [ -f "$HIVEMIND_DIR/REGISTRY.md" ]; then
  echo "WARNING: Hivemind already exists at $HIVEMIND_DIR"
  echo "Use registry-join instead of registry-init"
  exit 1
fi

# Create directory structure
mkdir -p "$HIVEMIND_DIR/agents"
mkdir -p "$HIVEMIND_DIR/sync/pending"
mkdir -p "$HIVEMIND_DIR/conflicts/active"
mkdir -p "$HIVEMIND_DIR/conflicts/resolved"
mkdir -p "$HIVEMIND_DIR/collective"

# Create REGISTRY.md
cat > "$HIVEMIND_DIR/REGISTRY.md" << EOF
# HIVEMIND REGISTRY
- ID: hivemind-$(date +%s)
- Created: $TIMESTAMP
- Conductor: $AGENT_ID
- Agents: 1
- Last sync: $TIMESTAMP
- Merge Strategy: conductor-wins

## Registered Agents
| Agent ID | Runtime | Role | Domains | Status |
|----------|---------|------|---------|--------|
| $AGENT_ID | $AGENT_RUNTIME | CONDUCTOR | all | ACTIVE |

## Partition Map
See: partition-map.md (created when second agent joins)

## Sync Status
- Pending events: 0
- Active conflicts: 0
- Collective patterns: 0
EOF

# Create conductor's agent manifest
cat > "$HIVEMIND_DIR/agents/$AGENT_ID.md" << EOF
# Agent Manifest: $AGENT_ID
- Runtime: $AGENT_RUNTIME
- Role: CONDUCTOR
- Registered: $TIMESTAMP
- Status: ACTIVE
- Memory Root: $WORKSPACE
- Domains: all (until partitioned)

## Capabilities
- Hooks: $([ -d "$WORKSPACE/.claude/hooks" ] || [ -d "$WORKSPACE/.openclaw/hooks" ] && echo "yes" || echo "no")
- Shell: yes
- Compile: $([ -f "$WORKSPACE/scripts/compile.sh" ] && echo "yes" || echo "no")

## Owned Domains
- ALL (default — will be partitioned when workers join)
EOF

# Create empty collective files
cat > "$HIVEMIND_DIR/collective/patterns.md" << 'EOF'
# Collective Patterns
# Cross-agent knowledge from independent observation
# Last updated: never

<!-- No patterns yet — requires 3+ agents with independent observations -->
EOF

cat > "$HIVEMIND_DIR/collective/promotions.md" << 'EOF'
# Knowledge Promotions
# Concepts promoted from individual → shared collective

| Concept | Source Agent | Promoted | Reason |
|---------|------------|----------|--------|
<!-- No promotions yet -->
EOF

# Initialize sync event log
echo "# Sync Event Log" > "$HIVEMIND_DIR/sync/events.log"
echo "# Format: timestamp | event-id | agent | type | domain | status" >> "$HIVEMIND_DIR/sync/events.log"
echo "$TIMESTAMP | init-$AGENT_ID | $AGENT_ID | INIT | all | COMPLETE" >> "$HIVEMIND_DIR/sync/events.log"

echo ""
echo "=== REGISTRY INITIALIZED ==="
echo "Hivemind: $HIVEMIND_DIR"
echo "Conductor: $AGENT_ID ($AGENT_RUNTIME)"
echo "Next: Register additional agents with their own manifests"
