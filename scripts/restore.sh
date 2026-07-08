#!/bin/bash
set -e

# Configuration
CONTAINER_NAME="hotel_mysql_container"
DB_NAME="hotel_bookings_db"
DB_USER="root"
DB_PASS="rootpassword"
LATEST_BACKUP="backups/backup.sql"

if [ -z "$LATEST_BACKUP" ]; then
  echo "❌ Error: No backup files (.sql.gz) found in $BACKUP_DIR"
  exit 1
fi

echo "🧹 Destroying existing database environment and persistent volumes..."
docker compose down -v

echo "🚀 Booting up a completely fresh local database container..."
docker compose up -d

echo "⏳ Waiting for MySQL to initialize and accept connections (15s)..."
sleep 15

echo "🔄 Restoring database from: $LATEST_BACKUP..."


docker exec -i "$CONTAINER_NAME" mysql -u"$DB_USER" -p"$DB_PASS" < "$LATEST_BACKUP"

echo "✅ Database restore executed completely!"
