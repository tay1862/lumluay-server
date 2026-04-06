#!/bin/sh
# ── PostgreSQL Automated Backup Script ──────────────────
# Runs daily via cron. Keeps BACKUP_RETENTION_DAYS days of backups.
set -e

TIMESTAMP=$(date +%Y%m%d_%H%M%S)
BACKUP_DIR="/backups"
BACKUP_FILE="${BACKUP_DIR}/lumluay_${TIMESTAMP}.sql.gz"
RETENTION_DAYS="${BACKUP_RETENTION_DAYS:-30}"

echo "[$(date)] Starting backup..."

# Create compressed backup (plain SQL format + gzip)
pg_dump --format=plain "${PGDATABASE}" | gzip > "${BACKUP_FILE}"

# Verify backup was created and is not empty
if [ ! -s "${BACKUP_FILE}" ]; then
    echo "[$(date)] ERROR: Backup file is empty or missing!"
    exit 1
fi

FILESIZE=$(du -h "${BACKUP_FILE}" | cut -f1)
echo "[$(date)] Backup complete: ${BACKUP_FILE} (${FILESIZE})"

# Remove old backups
DELETED=$(find "${BACKUP_DIR}" -name "lumluay_*.sql.gz" -mtime +${RETENTION_DAYS} -print -delete | wc -l)
echo "[$(date)] Cleaned up ${DELETED} old backup(s) (>${RETENTION_DAYS} days)"
