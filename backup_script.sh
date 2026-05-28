#!/bin/bash

BACKUP_DIR="/root/prakom-ai-persona"
OPENCLAW_DIR="/opt/openclaw"
WORKSPACE_DIR="$OPENCLAW_DIR/workspace"
AGENTS_DIR="$OPENCLAW_DIR/.agents"

echo "Memulai backup persona Prakom AI..."

# 1. Backup Workspace (AGENTS.md, SOUL.md, MEMORY.md, dll)
echo "Menyalin file utama persona dari workspace..."
cp $WORKSPACE_DIR/AGENTS.md $BACKUP_DIR/ 2>/dev/null
cp $WORKSPACE_DIR/SOUL.md $BACKUP_DIR/ 2>/dev/null
cp $WORKSPACE_DIR/USER.md $BACKUP_DIR/ 2>/dev/null
cp $WORKSPACE_DIR/IDENTITY.md $BACKUP_DIR/ 2>/dev/null
cp $WORKSPACE_DIR/TOOLS.md $BACKUP_DIR/ 2>/dev/null
cp $WORKSPACE_DIR/HEARTBEAT.md $BACKUP_DIR/ 2>/dev/null
cp $WORKSPACE_DIR/MEMORY.md $BACKUP_DIR/ 2>/dev/null
cp -r $WORKSPACE_DIR/memory $BACKUP_DIR/ 2>/dev/null

# 2. Backup SenopaTEA dan Custom Agents
echo "Menyalin konfigurasi agents (SenopaTEA, dll)..."
mkdir -p $BACKUP_DIR/.agents
cp -r $AGENTS_DIR/* $BACKUP_DIR/.agents/ 2>/dev/null

# 3. Git Operations
echo "Memproses Git..."
cd $BACKUP_DIR
git init
git add .
git commit -m "Backup persona AI & SenopaTEA: $(date +'%Y-%m-%d %H:%M:%S')"

echo "Backup lokal selesai!"
echo "Untuk mengunggah ke GitHub, pastikan Anda telah mengatur remote URL:"
echo "git remote add origin <URL_GITHUB_ANDA>"
echo "git push -u origin main"
