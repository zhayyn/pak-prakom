#!/bin/bash

BACKUP_DIR="${BACKUP_DIR:-$HOME/prakom-ai-persona}"
OPENCLAW_DIR="${OPENCLAW_DIR:-/opt/openclaw}"
WORKSPACE_DIR="${WORKSPACE_DIR:-$OPENCLAW_DIR/workspace}"
AGENTS_DIR="${AGENTS_DIR:-$OPENCLAW_DIR/.agents}"

echo "Memulai backup persona Prakom AI..."

# 1. Backup Workspace
cp $WORKSPACE_DIR/AGENTS.md $BACKUP_DIR/ 2>/dev/null
cp $WORKSPACE_DIR/SOUL.md $BACKUP_DIR/ 2>/dev/null
cp $WORKSPACE_DIR/USER.md $BACKUP_DIR/ 2>/dev/null
cp $WORKSPACE_DIR/IDENTITY.md $BACKUP_DIR/ 2>/dev/null
cp $WORKSPACE_DIR/TOOLS.md $BACKUP_DIR/ 2>/dev/null
cp $WORKSPACE_DIR/HEARTBEAT.md $BACKUP_DIR/ 2>/dev/null
cp $WORKSPACE_DIR/MEMORY.md $BACKUP_DIR/ 2>/dev/null
cp -r $WORKSPACE_DIR/memory $BACKUP_DIR/ 2>/dev/null

# 2. Backup SenopaTEA dan Custom Agents
mkdir -p $BACKUP_DIR/.agents
cp -r $AGENTS_DIR/* $BACKUP_DIR/.agents/ 2>/dev/null

# 3. Git Operations
cd $BACKUP_DIR
git add .
if git diff-index --quiet HEAD --; then
    echo "Tidak ada perubahan untuk di-backup hari ini."
else
    git commit -m "Backup persona AI & SenopaTEA: $(date +'%Y-%m-%d %H:%M:%S')"
    GIT_TERMINAL_PROMPT=0 git push origin main
    echo "Backup berhasil di-push ke GitHub."
fi
