# PostgreSQL — Private Database Server

**Server:** Debian 13 database VM · **Purpose:** store application data. This VM has **no public IP**.

```mermaid
flowchart LR
  API[Private Express API] -->|5432 private network only| DB[(PostgreSQL)]
  Internet -. no direct access .-> DB
```

## Install

```bash
sudo apt update
sudo apt install -y postgresql postgresql-contrib
sudo systemctl enable --now postgresql
sudo -u postgres psql -c "SELECT version();"
```

## Create the application database

Choose a strong password privately. Do not put it in source code or a `.env` file; store the final connection string in Azure Key Vault.

```bash
sudo -u postgres psql
```

```sql
CREATE ROLE yeti_app LOGIN PASSWORD '<STRONG-PASSWORD>';
CREATE DATABASE yeti_app OWNER yeti_app;
\q
```

## Allow only the backend subnet

Replace `<BACKEND_SUBNET_CIDR>` with the actual backend subnet. Never use `0.0.0.0/0`.

```bash
sudo sed -i "s/^#listen_addresses.*/listen_addresses = '0.0.0.0'/" /etc/postgresql/17/main/postgresql.conf
sudo tee -a /etc/postgresql/17/main/pg_hba.conf >/dev/null <<'EOF2'
host    yeti_app    yeti_app    <BACKEND_SUBNET_CIDR>    scram-sha-256
EOF2
sudo systemctl restart postgresql
```

The NSG must additionally allow TCP 5432 **only from the backend subnet**. Save the PostgreSQL connection string as a Key Vault secret; see [Key Vault guidance](https://github.com/YETI-Azure-LAB/YETI-StartUp-01/blob/main/KeyVault.md).
