#!/bin/bash
# ── Lumluay POS — Restore Database from Backup ─────────
# Usage: ./restore.sh <backup-file>
# Example: ./restore.sh /backups/lumluay_20250406_020000.sql.gz
set -euo pipefail

BACKUP_FILE="${1:?Usage: ./restore.sh <backup-file-path>}"
COMPOSE_FILE="docker-compose.prod.yml"

if [ ! -f "backups/$(basename "${BACKUP_FILE}")" ] && [ ! -f "${BACKUP_FILE}" ]; then
    echo "ERROR: Backup file not found: ${BACKUP_FILE}"
    echo "Available backups:"
    ls -lh backups/lumluay_*.sql.gz 2>/dev/null || echo "  (none)"
    exit 1
fi

echo "═══════════════════════════════════════════════════"
echo "  Lumluay POS — Database Restore"
echo "  Backup: ${BACKUP_FILE}"
echo "═══════════════════════════════════════════════════"
echo ""
echo "⚠️  WARNING: This will REPLACE the current database!"
read -p "Continue? (y/N): " CONFIRM
if [ "${CONFIRM}" != "y" ] && [ "${CONFIRM}" != "Y" ]; then
    echo "Aborted."
    exit 0
fi

# Stop the server to prevent writes
echo "Stopping server..."
docker compose -f "${COMPOSE_FILE}" stop lumluay-server

# Restore
echo "Restoring database..."
gunzip -c "${BACKUP_FILE}" | docker compose -f "${COMPOSE_FILE}" exec -T postgres pg_restore \
    -U postgres \
    -d lumluay \
    --clean \
    --if-exists \
    --no-owner \
    --no-privileges

# Restart
echo "Restarting server..."
docker compose -f "${COMPOSE_FILE}" start lumluay-server

echo ""
echo "═══════════════════════════════════════════════════"
echo "  Restore complete!"
echo "═══════════════════════════════════════════════════"
