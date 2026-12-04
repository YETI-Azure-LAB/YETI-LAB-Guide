#!/usr/bin/env bash
# Create one YETI Debian 13 VM: frontend, backend, or database.
# Usage: ./create-yeti-vm.sh 01 frontend ~/.ssh/yeti.pub 203.0.113.10/32
#        ./create-yeti-vm.sh 01 backend  ~/.ssh/yeti.pub
#        ./create-yeti-vm.sh 01 database ~/.ssh/yeti.pub

set -euo pipefail

TEAM=${1:?"Use: $0 <01-06> <frontend|backend|database> <ssh-public-key.pub> [ssh-source-cidr]"}
ROLE=${2:?"Missing VM role"}
SSH_KEY=${3:?"Missing public SSH key file"}
SSH_SOURCE_CIDR=${4:-}
SUBSCRIPTION_ID='220f1d9c-c9fc-4c70-b50b-28b90b27cb7a'
LOCATION='germanywestcentral'
VM_SIZE="${VM_SIZE:-Standard_D2lds_v7}" # Change only after checking cost and availability.
IMAGE='Debian:debian-13:13-gen2:latest'

[[ "$TEAM" =~ ^0[1-6]$ ]] || { echo 'Team must be 01 through 06.' >&2; exit 2; }
[[ "$ROLE" =~ ^(frontend|backend|database)$ ]] || { echo 'Role must be frontend, backend, or database.' >&2; exit 2; }
[[ -f "$SSH_KEY" ]] || { echo "Public key not found: $SSH_KEY" >&2; exit 2; }
[[ "$ROLE" != frontend || -n "$SSH_SOURCE_CIDR" ]] || { echo 'Frontend needs an SSH source CIDR, for example 203.0.113.10/32.' >&2; exit 2; }

RESOURCE_GROUP="RG-YETI-Startup-$TEAM"
VNET="vnet-yeti-startup-$TEAM"
SUBNET="snet-$ROLE"
NSG="nsg-yeti-startup-$TEAM-$ROLE"
NIC="nic-yeti-startup-$TEAM-$ROLE"
VM="vm-yeti-startup-$TEAM-$ROLE"
PUBLIC_IP="pip-yeti-startup-$TEAM-frontend"
ADDRESS_PREFIX="10.$((10#$TEAM)).0.0/16"
case "$ROLE" in
  frontend) SUBNET_PREFIX="10.$((10#$TEAM)).1.0/24" ;;
  backend) SUBNET_PREFIX="10.$((10#$TEAM)).2.0/24" ;;
  database) SUBNET_PREFIX="10.$((10#$TEAM)).3.0/24" ;;
esac

az account set --subscription "$SUBSCRIPTION_ID"
az group show --name "$RESOURCE_GROUP" --output none
az vm show --resource-group "$RESOURCE_GROUP" --name "$VM" --output none 2>/dev/null && {
  echo "VM already exists: $VM" >&2; exit 1;
} || true

read -r -p "Create $VM in $RESOURCE_GROUP? Type CREATE-VM: " CONFIRM
[[ "$CONFIRM" == 'CREATE-VM' ]] || { echo 'Cancelled.'; exit 0; }

# Create one VNet with three isolated subnets. Re-running keeps existing network resources.
az network vnet show --resource-group "$RESOURCE_GROUP" --name "$VNET" --output none 2>/dev/null || \
  az network vnet create --resource-group "$RESOURCE_GROUP" --name "$VNET" --location "$LOCATION" \
    --address-prefixes "$ADDRESS_PREFIX" --subnet-name snet-frontend --subnet-prefixes "10.$((10#$TEAM)).1.0/24" --output none
az network vnet subnet show --resource-group "$RESOURCE_GROUP" --vnet-name "$VNET" --name "$SUBNET" --output none 2>/dev/null || \
  az network vnet subnet create --resource-group "$RESOURCE_GROUP" --vnet-name "$VNET" --name "$SUBNET" --address-prefixes "$SUBNET_PREFIX" --output none

# Each VM receives its own Network Security Group. Only the frontend receives a public IP.
az network nsg show --resource-group "$RESOURCE_GROUP" --name "$NSG" --output none 2>/dev/null || \
  az network nsg create --resource-group "$RESOURCE_GROUP" --name "$NSG" --location "$LOCATION" --output none

if [[ "$ROLE" == frontend ]]; then
  az network nsg rule show --resource-group "$RESOURCE_GROUP" --nsg-name "$NSG" --name Allow-SSH-From-Workshop --output none 2>/dev/null || \
    az network nsg rule create --resource-group "$RESOURCE_GROUP" --nsg-name "$NSG" --name Allow-SSH-From-Workshop \
      --priority 100 --direction Inbound --access Allow --protocol Tcp --destination-port-ranges 22 \
      --source-address-prefixes "$SSH_SOURCE_CIDR" --output none
  az network public-ip show --resource-group "$RESOURCE_GROUP" --name "$PUBLIC_IP" --output none 2>/dev/null || \
    az network public-ip create --resource-group "$RESOURCE_GROUP" --name "$PUBLIC_IP" --location "$LOCATION" \
      --sku Standard --allocation-method Static --output none
  az network nic create --resource-group "$RESOURCE_GROUP" --name "$NIC" --location "$LOCATION" --vnet-name "$VNET" \
    --subnet "$SUBNET" --network-security-group "$NSG" --public-ip-address "$PUBLIC_IP" --output none
else
  az network nic create --resource-group "$RESOURCE_GROUP" --name "$NIC" --location "$LOCATION" --vnet-name "$VNET" \
    --subnet "$SUBNET" --network-security-group "$NSG" --output none
fi

# Create Debian 13 with SSH authentication. No password and no public IP for backend/database.
az vm create --resource-group "$RESOURCE_GROUP" --name "$VM" --location "$LOCATION" --nics "$NIC" \
  --image "$IMAGE" --size "$VM_SIZE" --admin-username yeti --ssh-key-values "$SSH_KEY" \
  --os-disk-size-gb 32 --storage-sku Premium_LRS \
  --tags Owner="YETI$TEAM" Project='Azure-StartUp' Purpose="$ROLE" --output none

az vm show -d --resource-group "$RESOURCE_GROUP" --name "$VM" \
  --query '{name:name,privateIp:privateIps,publicIp:publicIps,powerState:powerState}' --output table
