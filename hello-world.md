# Hello World — First Website on Azure

**Server:** Debian 13 frontend VM · **Goal:** publish a first website with NGINX. No API, PostgreSQL, React, or Vite is needed yet.

```mermaid
flowchart LR
  Browser -->|HTTP port 80| PublicIP[Frontend VM public IP]
  PublicIP --> NGINX
  NGINX --> HTML[index.html]
```

## 1. Install NGINX

```bash
# Update package repository
sudo apt update

# Install NGINX web server
sudo apt install -y nginx

# Start NGINX and enable automatic startup
sudo systemctl enable --now nginx

# Create the application directory
sudo mkdir -p /var/www/yeti-pwa

# Set directory ownership
sudo chown -R "$USER":www-data /var/www/yeti-pwa
```

## 2. Create Hello World

```bash
# Create a simple HTML page
echo '<h1>Hello World from YETI Azure Startup!</h1>' > /var/www/yeti-pwa/index.html
```

## 3. Configure NGINX

```bash
# Configure NGINX for long Azure DNS names
echo 'server_names_hash_bucket_size 128;' | \
sudo tee /etc/nginx/conf.d/server-names.conf > /dev/null

# Configure the default website
sudo tee /etc/nginx/sites-available/default > /dev/null <<'EOF'
server {
    listen 80 default_server;
    server_name _;

    root /var/www/yeti-pwa;
    index index.html;

    location / {
        try_files $uri $uri/ =404;
    }
}
EOF

# Validate the configuration
sudo nginx -t

# Reload NGINX
sudo systemctl reload nginx
```

## 4. Test the Website

```bash
# Test the website locally
curl http://localhost
```

Expected result:

```text
Hello World from YETI Azure Startup!
```

## 5. Open the Website in a Browser

Open the public IP address of the frontend VM:

```text
http://PUBLIC-IP
```

> **Azure network requirement:** The frontend VM Network Security Group must allow inbound TCP port **80**.

You have now published your first website on Microsoft Azure. An installable PWA requires additional components such as a web manifest and service worker.
