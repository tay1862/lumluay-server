#!/bin/bash
# ── Lumluay POS — VPS Initial Setup Script ──────────────
# Run this once on a fresh VPS to bootstrap the deployment.
# Usage: ./setup.sh <domain> <email>
set -euo pipefail

DOMAIN="${1:?Usage: ./setup.sh <domain> <certbot-email>}"
EMAIL="${2:?Usage: ./setup.sh <domain> <certbot-email>}"

echo "═══════════════════════════════════════════════════"
echo "  Lumluay POS — VPS Setup"
echo "  Domain: ${DOMAIN}"
echo "  Email:  ${EMAIL}"
echo "═══════════════════════════════════════════════════"

# ── Check prerequisites ────────────────────────────────
if ! command -v docker &>/dev/null; then
    echo "Installing Docker..."
    curl -fsSL https://get.docker.com | sh
    sudo systemctl enable docker
    sudo systemctl start docker
fi

if ! command -v docker compose &>/dev/null && ! docker compose version &>/dev/null; then
    echo "ERROR: docker compose plugin not found."
    exit 1
fi

# ── Create directories ─────────────────────────────────
mkdir -p backups certbot/conf certbot/www nginx/conf.d

# ── Generate .env if not exists ────────────────────────
if [ ! -f .env ]; then
    echo "Generating .env with random passwords..."
    DB_PASS=$(openssl rand -base64 32 | tr -d '=+/' | head -c 32)
    REDIS_PASS=$(openssl rand -base64 32 | tr -d '=+/' | head -c 32)

    cat > .env <<EOF
DOMAIN=${DOMAIN}
DB_PASSWORD=${DB_PASS}
REDIS_PASSWORD=${REDIS_PASS}
CERTBOT_EMAIL=${EMAIL}
BACKUP_RETENTION_DAYS=30
EOF
    echo ".env created with secure random passwords."
else
    echo ".env already exists, skipping generation."
fi

# ── Replace domain in nginx config ─────────────────────
if [ -f nginx/conf.d/default.conf ]; then
    sed -i "s/\${DOMAIN}/${DOMAIN}/g" nginx/conf.d/default.conf
fi

# ── Obtain SSL certificate ─────────────────────────────
echo ""
echo "── Step 1: Obtaining SSL certificate... ──"

# Start nginx temporarily for ACME challenge
docker compose -f docker-compose.prod.yml up -d nginx

# Request certificate
docker compose -f docker-compose.prod.yml run --rm certbot certonly \
    --webroot \
    --webroot-path=/var/www/certbot \
    --email "${EMAIL}" \
    --agree-tos \
    --no-eff-email \
    -d "${DOMAIN}" \
    -d "api.${DOMAIN}" \
    -d "pos.${DOMAIN}" \
    -d "insights.${DOMAIN}"

# Stop nginx
docker compose -f docker-compose.prod.yml down

# ── Start all services ─────────────────────────────────
echo ""
echo "── Step 2: Starting all services... ──"
docker compose -f docker-compose.prod.yml up -d

echo ""
echo "═══════════════════════════════════════════════════"
echo "  Deployment complete!"
echo ""
echo "  API:      https://api.${DOMAIN}"
echo "  POS:      https://pos.${DOMAIN}"
echo "  Insights: https://insights.${DOMAIN}"
echo ""
echo "  Logs:     docker compose -f docker-compose.prod.yml logs -f"
echo "  Status:   docker compose -f docker-compose.prod.yml ps"
echo "  Backup:   docker compose -f docker-compose.prod.yml exec pg-backup /usr/local/bin/backup.sh"
echo "═══════════════════════════════════════════════════"
