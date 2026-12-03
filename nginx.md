# NGINX — Frontend Server

**Server:** Debian 13 frontend VM · **Purpose:** serve the React/Vite PWA and proxy `/api` to the private API.

```mermaid
flowchart LR
  Browser -->|HTTPS| NGINX
  NGINX -->|PWA files| Vite[React / Vite dist]
  NGINX -->|/api| API[Private Express API]
```

## Install

```bash
sudo apt update
sudo apt install -y nginx
sudo systemctl enable --now nginx
sudo mkdir -p /var/www/yeti-pwa
sudo chown -R "$USER":www-data /var/www/yeti-pwa
```

## Build and publish the PWA

Run this in the prepared frontend code directory. The project uses JavaScript, React and Vite.

```bash
curl -fsSL https://deb.nodesource.com/setup_22.x | sudo -E bash -
sudo apt install -y nodejs
node --version
npm ci
npm run build
sudo rsync -a --delete dist/ /var/www/yeti-pwa/
```

## Configure NGINX

Replace `<DOMAIN>` and `<BACKEND_PRIVATE_IP>`; the backend has no public IP.

```bash
sudo tee /etc/nginx/sites-available/yeti-pwa >/dev/null <<'CONF'
server {
    listen 80;
    server_name <DOMAIN>;
    root /var/www/yeti-pwa;
    index index.html;

    location / {
        try_files $uri $uri/ /index.html;
    }

    location /api/ {
        proxy_pass http://<BACKEND_PRIVATE_IP>:3000/;
        proxy_set_header Host $host;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }
}
CONF
sudo ln -sf /etc/nginx/sites-available/yeti-pwa /etc/nginx/sites-enabled/yeti-pwa
sudo rm -f /etc/nginx/sites-enabled/default
sudo nginx -t
sudo systemctl reload nginx
```

Continue with [certbot.md](certbot.md) after DNS points the domain to this frontend VM.
