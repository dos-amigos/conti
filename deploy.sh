#!/bin/bash
# Deploy conti.dosamigos.it - uploada index.html e api.php via FTP
set -e

# Carica credenziali da .env
DIR="$(cd "$(dirname "$0")" && pwd)"
source "$DIR/.env"

FTP_USER="dosamigos.it"
FTP_PASS="$VPS_PW"
FTP_HOST="$VPS_HOST"
REMOTE_DIR="conti.dosamigos.it"

echo "Deploying to $FTP_HOST/$REMOTE_DIR..."

# Upload index.html
curl -s -T "$DIR/index.html" "ftp://$FTP_HOST/$REMOTE_DIR/index.html" --user "$FTP_USER:$FTP_PASS"
echo "  index.html OK"

# Upload api.php
curl -s -T "$DIR/api.php" "ftp://$FTP_HOST/$REMOTE_DIR/api.php" --user "$FTP_USER:$FTP_PASS"
echo "  api.php OK"

echo "Deploy completato!"
