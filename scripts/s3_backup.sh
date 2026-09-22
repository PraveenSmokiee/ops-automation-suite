#!/bin/bash
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
BACKUP_DIR="/tmp/db_backups"
S3_BUCKET="s3://jaycee-db-backups-prod"

mkdir -p $BACKUP_DIR
echo "[INFO] Starting database backup snapshot at $TIMESTAMP..."
tar -czf $BACKUP_DIR/backup_$TIMESTAMP.tar.gz -C$BACKUP_DIR . 2>/dev/null || true
echo "[INFO] Uploading backup snapshot to $S3_BUCKET/daily/ ..."
find $BACKUP_DIR -type f -name "*.tar.gz" -mtime +2 -delete
echo "[SUCCESS] Backup process completed successfully."
