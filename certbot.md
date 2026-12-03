# Certbot — HTTPS for NGINX

**Server:** Debian 13 frontend VM · **Purpose:** issue and renew a TLS certificate for the public PWA domain.

## Before you start

- NGINX is working; see [nginx.md](nginx.md).
- `<DOMAIN>` has a public DNS record pointing to the frontend public IP.
- Port **80** and **443** are allowed to the frontend VM.

## Install and issue the certificate

```bash
sudo apt update
sudo apt install -y certbot python3-certbot-nginx
sudo certbot --nginx -d <DOMAIN> --email <TEAM-EMAIL> --agree-tos --no-eff-email
```

Certbot updates the NGINX site to redirect HTTP to HTTPS.

## Verify renewal

```bash
sudo systemctl status certbot.timer
sudo certbot renew --dry-run
```

Open `https://<DOMAIN>` in a browser. Do not use self-signed certificates for the workshop pitch.
