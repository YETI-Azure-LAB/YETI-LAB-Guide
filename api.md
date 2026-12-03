# Express API — Backend Server

**Server:** Debian 13 backend VM · **Purpose:** provide a private REST API for the PWA.

```mermaid
flowchart LR
  PWA -->|HTTPS /api| NGINX
  NGINX -->|private HTTP| Express[Node.js + Express]
  Express -->|managed identity| KV[Azure Key Vault]
  Express -->|private TCP 5432| PostgreSQL
```

## Install Node.js and the prepared API

```bash
curl -fsSL https://deb.nodesource.com/setup_22.x | sudo -E bash -
sudo apt install -y nodejs
node --version
cd /opt/yeti-api
npm ci
npm install express @azure/identity @azure/keyvault-secrets
```

The API listens only on its private network interface, for example port `3000`. NGINX is the only public entry point.

## Use Key Vault, never `.env`

1. Enable a managed identity on the backend VM.
2. Grant that identity **Key Vault Secrets User** on the startup Key Vault.
3. In the API, use `DefaultAzureCredential` and `SecretClient` to read required secrets.
4. Keep the Key Vault URI as non-secret deployment configuration; keep all secret values in Key Vault.

Minimal JavaScript pattern:

```js
import { DefaultAzureCredential } from "@azure/identity";
import { SecretClient } from "@azure/keyvault-secrets";

const client = new SecretClient(process.env.KEY_VAULT_URI, new DefaultAzureCredential());
const databaseUrl = (await client.getSecret("DATABASE-URL")).value;
```

The API may receive the non-secret `KEY_VAULT_URI` from its systemd service configuration. It must never return `databaseUrl` or any other secret to the PWA.

## Run as a service

Create a dedicated service user and use the prepared systemd unit from the base code. Then verify the private API locally:

```bash
curl http://127.0.0.1:3000/health
```

After the health check succeeds, configure the frontend NGINX proxy in [nginx.md](nginx.md). Use [prisma.md](prisma.md) for database migrations.
