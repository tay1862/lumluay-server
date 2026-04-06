# Lumluay POS — VPS Deployment

Production deployment using Docker Compose with Nginx, SSL, and automated backups.

## Architecture

```
Internet → Nginx (443) → Serverpod (8080/8081/8082)
                        → PostgreSQL (5432)
                        → Redis (6379)
```

## Quick Start

```bash
# 1. Copy deploy/ folder to your VPS
scp -r deploy/ user@your-vps:~/lumluay/

# 2. SSH into VPS
ssh user@your-vps
cd ~/lumluay

# 3. Run setup (installs Docker, generates passwords, obtains SSL)
chmod +x scripts/*.sh
./scripts/setup.sh kanghan.site admin@kanghan.site

# 4. Done! Services are running.
```

## DNS Setup

Before running setup, point these DNS records to your VPS IP:

| Type | Name | Value |
|------|------|-------|
| A | kanghan.site | YOUR_VPS_IP |
| A | api.kanghan.site | YOUR_VPS_IP |
| A | app.kanghan.site | YOUR_VPS_IP |
| A | insights.kanghan.site | YOUR_VPS_IP |

## Commands

```bash
# View logs
docker compose -f docker-compose.prod.yml logs -f

# Check status
docker compose -f docker-compose.prod.yml ps

# Deploy update
./scripts/deploy.sh

# Manual backup
docker compose -f docker-compose.prod.yml exec pg-backup /usr/local/bin/backup.sh

# Restore from backup
./scripts/restore.sh backups/lumluay_20250406_020000.sql.gz

# Restart all services
docker compose -f docker-compose.prod.yml restart

# Stop all services
docker compose -f docker-compose.prod.yml down
```

## Backups

- **Automated**: Daily at 2:00 AM via cron in `pg-backup` container
- **Location**: `backups/` directory
- **Retention**: 30 days (configurable via `BACKUP_RETENTION_DAYS`)
- **Format**: Compressed PostgreSQL custom dump (`.sql.gz`)

## SSL Renewal

Certbot auto-renews certificates every 12 hours (checks + renews if needed).

## Monitoring

Check container health:
```bash
docker compose -f docker-compose.prod.yml ps
docker stats
```
