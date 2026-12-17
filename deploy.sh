#!/bin/bash
set -e

APP_DIR="$HOME/blue-green-practice"

cd "$APP_DIR"

echo "Starting Green application..."

PORT=3001 APP_VERSION=Green pm2 start app.js \
  --name green-app --update-env || \
PORT=3001 APP_VERSION=Green pm2 restart green-app --update-env

echo "Waiting for Green application..."

for i in {1..10}; do
    if curl -fsS http://localhost:3001 | grep -q "Version: Green"; then
        echo "Green application is healthy"
        break
    fi

    if [ "$i" -eq 10 ]; then
        echo "Green health check failed"
        exit 1
    fi

    sleep 2
done

echo "Switching Nginx traffic to Green..."

sudo sed -i 's/127.0.0.1:3000/127.0.0.1:3001/' \
  /etc/nginx/sites-available/blue-green

sudo nginx -t
sudo systemctl reload nginx

echo "Checking live application..."

curl -fsS http://localhost | grep -q "Version: Green"

echo "Blue-Green deployment successful!"
