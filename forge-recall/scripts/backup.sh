#!/bin/bash
# backup.sh — Pre-modification backup
# Usage: ./backup.sh [workspace_root] [file_or_dir_to_backup]
# Creates timestamped backup in .forge/recall/backups/

WORKSPACE="${1:-.}"
TARGET="${2:-}"
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
BACKUP_DIR="$WORKSPACE/.forge/recall/backups/$TIMESTAMP"

mkdir -p "$BACKUP_DIR"

if [ -z "$TARGET" ]; then
  # Backup all known memory files
  for pattern in MEMORY.md AGENTS.md agents.md memory/ wiki/ knowledge/ life/ para/; do
    if [ -e "$WORKSPACE/$pattern" ]; then
      cp -r "$WORKSPACE/$pattern" "$BACKUP_DIR/" 2>/dev/null
    fi
  done
else
  cp -r "$TARGET" "$BACKUP_DIR/"
fi

echo "Backup created: $BACKUP_DIR"
echo "Files backed up: $(find "$BACKUP_DIR" -type f | wc -l)"
echo "$TIMESTAMP" >> "$WORKSPACE/.forge/recall/backups/MANIFEST.log"
