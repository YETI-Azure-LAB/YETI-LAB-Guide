# Prisma — Database ORM

**Server:** Debian 13 backend VM · **Purpose:** let the Express API use PostgreSQL through a typed schema and migrations.

```mermaid
flowchart LR
  Express --> Prisma[Prisma Client]
  Prisma --> PostgreSQL
```

## Install in the prepared API project

```bash
curl -fsSL https://deb.nodesource.com/setup_22.x | sudo -E bash -
sudo apt install -y nodejs
npm ci
npm install prisma @prisma/client
```

The prepared code must contain `prisma/schema.prisma` with a PostgreSQL datasource:

```prisma
datasource db {
  provider = "postgresql"
  url      = env("DATABASE_URL")
}
```

## Run a migration without a `.env` file

The backend VM must use a managed identity with permission to read its Key Vault secret. Replace `<VAULT>` and `DATABASE-URL`.

```bash
export DATABASE_URL="$(az keyvault secret show --vault-name <VAULT> --name DATABASE-URL --query value --output tsv)"
npx prisma migrate deploy
unset DATABASE_URL
```

`DATABASE_URL` exists only in the current command session; it is not written to a `.env` file. Never commit `prisma/.env`, `.env`, or a database password.
