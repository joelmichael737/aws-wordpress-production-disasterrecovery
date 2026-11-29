
#!/bin/bash

# WordPress Production and DR S3 Synchronization
# Usage:
#   sudo bash s3-sync-cron.sh production
#   sudo bash s3-sync-cron.sh dr

set -e

CODE_BUCKET="wordpress-code-joelcloud2909"
MEDIA_BUCKET="wordpress-mediaasset-joelcloud2909"
WEB_ROOT="/var/www/html"
CRON_FILE="/etc/cron.d/wordpress-s3-sync"

# Install and start cron service
dnf install -y cronie
systemctl enable crond
systemctl start crond

# Verify AWS CLI and IAM role access
if ! command -v aws >/dev/null 2>&1; then
    echo "AWS CLI is not installed."
    exit 1
fi

aws sts get-caller-identity >/dev/null

# Configure synchronization based on environment
case "$1" in
  production)
    cat > "$CRON_FILE" <<EOF
*/2 * * * * root aws s3 sync $WEB_ROOT/wp-content/uploads/ s3://$MEDIA_BUCKET/ --delete
*/2 * * * * root aws s3 sync $WEB_ROOT/ s3://$CODE_BUCKET/ --delete --exclude "wp-config.php"
EOF
    ;;

  dr)
    cat > "$CRON_FILE" <<EOF
*/2 * * * * root aws s3 sync s3://$MEDIA_BUCKET/ $WEB_ROOT/wp-content/uploads/ --delete
*/2 * * * * root aws s3 sync s3://$CODE_BUCKET/ $WEB_ROOT/ --delete --exclude "wp-config.php"
EOF
    ;;

  *)
    echo "Usage: sudo bash s3-sync-cron.sh production|dr"
    exit 1
    ;;
esac

chmod 644 "$CRON_FILE"
systemctl restart crond

echo "S3 synchronization cron configured successfully!"

