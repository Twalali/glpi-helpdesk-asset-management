#!/usr/bin/env bash
set -euo pipefail

FILE="${1:?Usage: $0 backup.sql.gz}"
TEST_DB="glpi_restore_test"

if [[ ! -f "$FILE" ]]; then
    echo "Error: Backup file not found: $FILE" >&2
    exit 1
fi

gzip -t "$FILE"

# Create a separate test database; never overwrite an existing one.
sudo mariadb --skip-ssl -e "CREATE DATABASE $TEST_DB"

# Restore the backup into the test database.
gunzip -c "$FILE" | sudo mariadb --skip-ssl "$TEST_DB"

# Display the first 10 restored tables.
sudo mariadb --skip-ssl -N -e "SHOW TABLES FROM $TEST_DB" | sed -n '1,10p'

echo "Restoration successful: $TEST_DB"
