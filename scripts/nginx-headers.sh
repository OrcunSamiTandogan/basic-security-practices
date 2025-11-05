#!/bin/bash
# Nginx Security Headers Setup Script

set -e

DOMAIN="${1:-}"

if [[ -z "$DOMAIN" ]]; then
    echo "Usage: $0 <domain>"
    echo "Example: $0 example.com"
    echo ""
    echo "Or run interactively:"
    read -p "Enter domain name: " DOMAIN
fi

NGINX_CONF="/etc/nginx/sites-available/$DOMAIN"

if [[ ! -f "$NGINX_CONF" ]]; then
    echo "✗ Nginx config not found: $NGINX_CONF"
    echo "  Available configs:"
    ls -1 /etc/nginx/sites-available/
    exit 1
fi

echo "═══ Nginx Security Headers Setup ═══"
echo "Domain: $DOMAIN"
echo "Config: $NGINX_CONF"
echo ""

# Backup config
echo "[1/3] Backing up nginx config..."
sudo cp "$NGINX_CONF" "${NGINX_CONF}.backup-$(date +%Y%m%d-%H%M%S)"

# Check if headers already exist
if grep -q "X-Frame-Options" "$NGINX_CONF"; then
    echo "⚠ Security headers already present, skipping..."
    exit 0
fi

# Add security headers
echo "[2/3] Adding security headers..."
sudo tee -a "$NGINX_CONF" > /dev/null << 'EOF'

    # Security Headers
    add_header X-Frame-Options "SAMEORIGIN" always;
    add_header X-Content-Type-Options "nosniff" always;
    add_header X-XSS-Protection "1; mode=block" always;
    add_header Referrer-Policy "strict-origin-when-cross-origin" always;
    add_header Strict-Transport-Security "max-age=31536000; includeSubDomains" always;
    add_header Permissions-Policy "geolocation=(), microphone=(), camera=()" always;
    
    # Hide Nginx version
    server_tokens off;
EOF

# Test and reload
echo "[3/3] Testing and reloading nginx..."
sudo nginx -t

if [[ $? -eq 0 ]]; then
    sudo systemctl reload nginx
    echo ""
    echo "✓ Security headers configured successfully!"
    echo ""
    echo "Verify with:"
    echo "  curl -I https://$DOMAIN | grep -i 'x-frame\\|strict-transport'"
    echo ""
else
    echo "✗ Nginx config test failed"
    echo "  Restoring backup..."
    sudo cp "${NGINX_CONF}.backup-$(date +%Y%m%d-%H%M%S)" "$NGINX_CONF"
    exit 1
fi
