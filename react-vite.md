# React + Vite — PWA Frontend

**Server:** Debian 13 frontend VM for production · **Purpose:** build the browser interface of the YETI PWA with React, JavaScript and Vite.

```mermaid
flowchart LR
  Developer -->|npm run dev| Vite[Vite development server]
  Vite --> React[React components]
  React -->|/api| API[Express REST API]
  Developer -->|npm run build| Dist[dist/]
  Dist --> NGINX
```

## 1. Install and run the prepared project

```bash
curl -fsSL https://deb.nodesource.com/setup_22.x | sudo -E bash -
sudo apt install -y nodejs
node --version
cd /path/to/prepared-frontend
npm ci
npm run dev
```

Open the local URL printed by Vite, usually `http://localhost:5173`.

## 2. Minimal React component

Create components in `src/`. Keep the browser API path relative; NGINX routes `/api` to the private backend in production.

```jsx
import { useEffect, useState } from "react";

export default function App() {
  const [message, setMessage] = useState("Loading...");

  useEffect(() => {
    fetch("/api/health")
      .then((response) => response.json())
      .then((data) => setMessage(data.status))
      .catch(() => setMessage("API unavailable"));
  }, []);

  return <main><h1>Our Startup PWA</h1><p>{message}</p></main>;
}
```

## 3. Local API development

When the Express API runs locally on port `3000`, add this Vite proxy to `vite.config.js`:

```js
import { defineConfig } from "vite";
import react from "@vitejs/plugin-react";

export default defineConfig({
  plugins: [react()],
  server: { proxy: { "/api": "http://localhost:3000" } }
});
```

Do not put secrets, Key Vault values, database URLs, or API keys in React code. Everything in a browser bundle is public.

## 4. Production build

```bash
npm run build
sudo rsync -a --delete dist/ /var/www/yeti-pwa/
```

NGINX serves `dist/`; follow [nginx.md](nginx.md) and [certbot.md](certbot.md) for HTTPS deployment.

## Workshop rule

Do not create `.env` or `.env.local` files. Use Azure Key Vault only for secrets, and let the trusted Express backend retrieve them. The PWA receives only public API responses.
