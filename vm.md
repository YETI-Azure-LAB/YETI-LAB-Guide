# Infrastructure as Code — Create a Debian VM

Use [create-yeti-vm.sh](create-yeti-vm.sh) from the VS Code Bash terminal. The script creates one Debian 13 VM, its NIC, NSG and subnet. It uses the workshop Resource Group and asks for `CREATE-VM` before creating billable resources.

```mermaid
flowchart LR
  CLI[Azure CLI / Bash] --> VNet[VNet]
  VNet --> FE[Frontend subnet + public VM]
  VNet --> BE[Backend subnet + private VM]
  VNet --> DB[Database subnet + private VM]
```

## Before you start

1. Sign in: `az login`
2. Create a public key from the downloaded PEM file: [ssh-key.md](ssh-key.md).
3. Know your current public IP address and add `/32`, for example `203.0.113.10/32`.
4. Review the VM size in the script. `Standard_D2lds_v7` follows the manual example and has ongoing cost.

## Create the three-tier VMs

```bash
chmod +x create-yeti-vm.sh

# Public frontend VM; SSH is limited to the workshop public IP/CIDR.
./create-yeti-vm.sh 01 frontend /path/to/YETY-VM-2026_key.pub 203.0.113.10/32

# Private backend VM; no public IP.
./create-yeti-vm.sh 01 backend /path/to/YETY-VM-2026_key.pub

# Private database VM; no public IP.
./create-yeti-vm.sh 01 database /path/to/YETY-VM-2026_key.pub
```

Replace `01` with the startup number. The script creates resources only in the matching `RG-YETI-Startup-NN` Resource Group.

## What the script creates

- `vnet-yeti-startup-NN` with separate frontend, backend and database subnets.
- One Network Security Group per VM.
- A static public IP and source-restricted SSH rule **only** for the frontend VM.
- Debian 13, 32 GB Premium SSD, SSH-key authentication and tags: `Owner`, `Project`, `Purpose`.

Backend and database VMs have no public IP. Reach them only through the frontend VM or another approved private-access method. Add HTTP/HTTPS and internal API/database NSG rules deliberately; do not open all ports to the internet.

## Verify

```bash
az vm list --resource-group RG-YETI-Startup-01 --show-details --output table
```

Destroy unused workshop resources after the exercise to avoid ongoing cost.
