# Azure CLI — Create One Debian 13 VM

This is a **manual Infrastructure as Code exercise**. Type or paste the commands one by one in the VS Code Bash terminal. There is no automation script and no confirmation prompt.

> This minimal example follows the manually created frontend VM. It creates billable resources and opens SSH to the internet for the workshop. Restrict SSH to a known IP address before using this outside the classroom.

```mermaid
flowchart LR
  Bash[VS Code Bash terminal] --> CLI[Azure CLI]
  CLI --> VM[Debian 13 VM]
  CLI --> NIC[Network interface]
  CLI --> PIP[Public IP]
  CLI --> NSG[NSG: SSH 22]
```

## 1. Sign in and select the subscription

```bash
az login
az account set --subscription "220f1d9c-c9fc-4c70-b50b-28b90b27cb7a"
az account show --output table
```

## 2. Set the values for Startup 01

Change only the values that belong to your startup and VM purpose.

```bash
RESOURCE_GROUP="RG-YETI-Startup-01"
LOCATION="germanywestcentral"
VM_NAME="vm-yeti-startup-01-frontend"
ADMIN_USER="yeti"
SSH_KEY="/home/christian/Downloads/YETY-VM-2026_key.pub"
```

The SSH key must be a **public** `.pub` file. See [ssh-key.md](ssh-key.md).

## 3. Create the VM

```bash
az vm create \
  --resource-group "$RESOURCE_GROUP" \
  --name "$VM_NAME" \
  --location "$LOCATION" \
  --image "Debian:debian-13:13-gen2:latest" \
  --size "Standard_D2lds_v7" \
  --admin-username "$ADMIN_USER" \
  --ssh-key-values "$SSH_KEY" \
  --os-disk-size-gb 32 \
  --storage-sku "Premium_LRS" \
  --public-ip-sku "Standard" \
  --nsg-rule "SSH" \
  --tags Owner="YETI01" Project="Azure-StartUp" Purpose="Frontend"
```

Azure creates the VM, operating-system disk, network interface, public IP, network security group, virtual network, and subnet if they do not already exist.

## 4. Display the public IP and connect

```bash
PUBLIC_IP=$(az vm show -d --resource-group "$RESOURCE_GROUP" --name "$VM_NAME" --query publicIps --output tsv)
echo "$PUBLIC_IP"
ssh -i /home/christian/Downloads/YETY-VM-2026_key.pem "$ADMIN_USER@$PUBLIC_IP"
```

## Three-tier reminder

Use this simple command first to learn VM creation. For the actual architecture, only the **frontend** receives a public IP. The backend and database VMs must be private and use dedicated subnets and NSG rules.

After the workshop, stop or delete unused VMs to avoid ongoing cost.
