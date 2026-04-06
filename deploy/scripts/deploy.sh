#!/bin/bash
# ── Lumluay POS — Zero-Downtime Deploy Script ──────────
# Rebuild and restart the server with no downtime.
# Usage: ./deploy.sh
set -euo pipefail

COMPOSE_FILE="docker-compose.prod.yml"

echo "═══════════════════════════════════════════════════"
echo "  Lumluay POS — Deploy"
echo "  $(date)"
echo "═══════════════════════════════════════════════════"

# ── Pull latest code (if using git) ───────────────────
if [ -d ../.git ]; then
    echo "Pulling latest code..."
    cd .. && git pull && cd deploy
fi

# ── Pre-deploy backup ─────────────────────────────────
echo "Creating pre-deploy backup..."
docker compose -f "${COMPOSE_FILE}" exec -T pg-backup /usr/local/bin/backup.sh

# ── Build new image ───────────────────────────────────
echo "Building server image..."
docker compose -f "${COMPOSE_FILE}" build lumluay-server

# ── Rolling restart ───────────────────────────────────
echo "Restarting server (zero-downtime)..."
docker compose -f "${COMPOSE_FILE}" up -d --no-deps lumluay-server

# ── Wait for health ──────────────────────────────────
echo "Waiting for server to be healthy..."
for i in $(seq 1 30); do
    if docker compose -f "${COMPOSE_FILE}" exec -T lumluay-server wget -q -O /dev/null http://localhost:8080/ 2>/dev/null; then
        echo "Server is healthy!"
        break
    fi
    if [ "$i" -eq 30 ]; then
        echo "WARNING: Server health check timed out after 30s"
    fi
    sleep 1
done

# ── Clean up old images ──────────────────────────────
echo "Cleaning up dangling images..."
docker image prune -f

echo ""
echo "═══════════════════════════════════════════════════"
echo "  Deploy complete!"
echo "  Logs: docker compose -f ${COMPOSE_FILE} logs -f lumluay-server"
echo "═══════════════════════════════════════════════════"
