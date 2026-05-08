#!/bin/bash
# sync-check.sh — Check for pending sync events and display status
# Usage: ./sync-check.sh [workspace_root] [agent_id]
# Designed to run at session start via hook

WORKSPACE="${1:-.}"
AGENT_ID="${2:-unknown}"
HIVEMIND_DIR="$WORKSPACE/.hivemind"

if [ ! -d "$HIVEMIND_DIR" ]; then
  echo "No hivemind found at $WORKSPACE"
  exit 0
fi

# Count pending sync events
PENDING_DIR="$HIVEMIND_DIR/sync/pending"
PENDING_COUNT=$(find "$PENDING_DIR" -name "*.md" 2>/dev/null | wc -l)

# Count events from OTHER agents (exclude own)
OTHER_EVENTS=$(find "$PENDING_DIR" -name "*.md" 2>/dev/null | grep -v "$AGENT_ID" | wc -l)

# Count active conflicts
CONFLICT_COUNT=$(find "$HIVEMIND_DIR/conflicts/active" -name "*.md" 2>/dev/null | wc -l)

# Count registered agents
AGENT_COUNT=$(find "$HIVEMIND_DIR/agents" -name "*.md" 2>/dev/null | wc -l)

# Output status
echo "=== HIVEMIND SYNC STATUS ==="
echo "Agents: $AGENT_COUNT registered"
echo "Pending sync events: $PENDING_COUNT ($OTHER_EVENTS from other agents)"
echo "Active conflicts: $CONFLICT_COUNT"

if [ "$OTHER_EVENTS" -gt 0 ]; then
  echo ""
  echo "--- Pending Events (from others) ---"
  find "$PENDING_DIR" -name "*.md" ! -name "*$AGENT_ID*" -exec head -5 {} \; 2>/dev/null
  echo ""
  echo "ACTION NEEDED: Review and merge pending events"
fi

if [ "$CONFLICT_COUNT" -gt 0 ]; then
  echo ""
  echo "--- Active Conflicts ---"
  ls "$HIVEMIND_DIR/conflicts/active/" 2>/dev/null
  echo ""
  echo "ACTION NEEDED: Resolve conflicts"
fi

if [ "$OTHER_EVENTS" -eq 0 ] && [ "$CONFLICT_COUNT" -eq 0 ]; then
  echo "Status: ✅ ALL SYNCED"
fi

# Check for stale agents (no events in 7+ days)
echo ""
for manifest in "$HIVEMIND_DIR/agents"/*.md; do
  AGENT=$(basename "$manifest" .md)
  LAST_EVENT=$(grep "$AGENT" "$HIVEMIND_DIR/sync/events.log" 2>/dev/null | tail -1 | cut -d'|' -f1)
  if [ -n "$LAST_EVENT" ]; then
    echo "Agent $AGENT — last active: $LAST_EVENT"
  fi
done
