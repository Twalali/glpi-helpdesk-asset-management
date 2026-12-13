#!/usr/bin/env bash
set -euo pipefail
umask 077

DB_NAME="${DB_NAME:-glpi}"
DIR="$HOME/glpi-backups"
mkdir -p "$DIR"
FILE="$DIR/${DB_NAME}_$(date +%F_%H%M%S).sql.gz"

sudo mariadb-dump --skip-ssl --single-transaction "$DB_NAME" | gzip > "$FILE"
gzip -t "$FILE"
echo "Backup saved: $FILE"
