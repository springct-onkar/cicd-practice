
#!/bin/bash
set -e

APP_DIR="/home/onkarjaitalkar/cicd-practice"
NODE_BIN="/home/onkarjaitalkar/.nvm/versions/node/v22.23.5/bin"
PM2="$NODE_BIN/pm2"
NGINX_CONFIG="/etc/nginx/sites-available/blue-green"

cd "$APP_DIR"

echo "Starting Green application..."

PORT=3001 APP_VERSION=Green "$PM2" start app.js \
  --name green-app --update-env 2>/dev/null || \
PORT=3001 APP_VERSION=Green "$PM2" restart green-app --update-env

echo "Checking Green application..."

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

echo "Switching Nginx to Green..."

sudo sed -i 's/127.0.0.1:3000/127.0.0.1:3001/' "$NGINX_CONFIG"

sudo nginx -t
sudo systemctl reload nginx

echo "Verifying deployment..."

curl -fsS http://localhost | grep -q "Version: Green"

echo "Blue-Green deployment completed successfully!"

