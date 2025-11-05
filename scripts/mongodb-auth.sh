#!/bin/bash
# MongoDB Authentication Setup Script

set -e

DB_NAME="${1:-myapp_db}"
ADMIN_USER="${2:-admin}"
APP_USER="${3:-app_user}"

echo "═══ MongoDB Authentication Setup ═══"
echo ""
echo "Database: $DB_NAME"
echo "Admin User: $ADMIN_USER"
echo "App User: $APP_USER"
echo ""

# Generate strong passwords
ADMIN_PASSWORD=$(openssl rand -base64 24)
APP_PASSWORD=$(openssl rand -base64 24)

# Stop MongoDB
echo "[1/5] Stopping MongoDB..."
sudo systemctl stop mongod || true

# Backup current config
echo "[2/5] Backing up mongod.conf..."
sudo cp /etc/mongod.conf /etc/mongod.conf.backup-$(date +%Y%m%d-%H%M%S)

# Enable authentication in config
echo "[3/5] Enabling authentication..."
if ! grep -q "^security:" /etc/mongod.conf; then
    echo "" | sudo tee -a /etc/mongod.conf
    echo "security:" | sudo tee -a /etc/mongod.conf
    echo "  authorization: enabled" | sudo tee -a /etc/mongod.conf
fi

# Start MongoDB
echo "[4/5] Starting MongoDB..."
sudo systemctl start mongod
sleep 3

# Create users
echo "[5/5] Creating users..."
mongosh << EOF
use admin
db.createUser({
  user: "$ADMIN_USER",
  pwd: "$ADMIN_PASSWORD",
  roles: ["userAdminAnyDatabase", "readWriteAnyDatabase"]
})

use $DB_NAME
db.createUser({
  user: "$APP_USER",
  pwd: "$APP_PASSWORD",
  roles: [{ role: "readWrite", db: "$DB_NAME" }]
})
EOF

# Save credentials
CREDENTIALS_FILE="$HOME/.mongodb-credentials-$(date +%Y%m%d).txt"
cat > "$CREDENTIALS_FILE" << EOF
MongoDB Credentials - Created $(date)
═══════════════════════════════════

Admin User: $ADMIN_USER
Admin Password: $ADMIN_PASSWORD

App User: $APP_USER
App Password: $APP_PASSWORD

Database: $DB_NAME

Connection Strings:
-------------------
Admin: mongodb://$ADMIN_USER:$ADMIN_PASSWORD@localhost:27017/admin
App:   mongodb://$APP_USER:$APP_PASSWORD@localhost:27017/$DB_NAME

Add to your .env file:
----------------------
MONGODB_URL=mongodb://$APP_USER:$APP_PASSWORD@localhost:27017/$DB_NAME

EOF

chmod 600 "$CREDENTIALS_FILE"

echo ""
echo "✓ MongoDB authentication configured successfully!"
echo ""
echo "⚠ IMPORTANT: Credentials saved to $CREDENTIALS_FILE"
echo "  Copy these to a secure password manager and DELETE this file:"
echo "  rm $CREDENTIALS_FILE"
echo ""
echo "  Update your application's .env file with the connection string."
echo ""

