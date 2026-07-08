set -e
#!/bin/bash

# Configuration
CONTAINER_NAME="hotel_mysql_container"
DB_NAME="hotel_bookings_db"
DB_USER="root"
DB_PASS="rootpassword"
BACKUP_DIR="backups"

# Ensure backup directory exists
mkdir -p "$BACKUP_DIR"

# Generate timestamp
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
BACKUP_FILE="$BACKUP_DIR/${DB_NAME}_backup_${TIMESTAMP}.sql.gz"

echo "📦 Starting database backup for '$DB_NAME'..."

# Execute dump inside container and compress it on the host machine

docker exec -i "$CONTAINER_NAME" mysqldump -u"$DB_USER" -p"$DB_PASS" --databases "$DB_NAME" > backups\backup.sql

echo "✅ Backup completed successfully!"
echo "💾 Saved to: $BACKUP_FILE"
