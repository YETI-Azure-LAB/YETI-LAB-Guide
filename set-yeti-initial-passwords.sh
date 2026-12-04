#!/usr/bin/env bash
# Resets the initial password for yeti01 through yeti30.
# The password is prompted locally, never printed, and never written to disk.
#
# Usage:
#   chmod +x set-yeti-initial-passwords.sh
#   ./set-yeti-initial-passwords.sh --dry-run
#   ./set-yeti-initial-passwords.sh

set -euo pipefail

SUBSCRIPTION_ID='220f1d9c-c9fc-4c70-b50b-28b90b27cb7a'
DRY_RUN=false

if [[ ${1:-} == '--dry-run' ]]; then
  DRY_RUN=true
elif [[ $# -gt 0 ]]; then
  echo 'Usage: ./set-yeti-initial-passwords.sh [--dry-run]' >&2
  exit 2
fi

command -v az >/dev/null || { echo 'Azure CLI is required.' >&2; exit 1; }
command -v jq >/dev/null || { echo 'jq is required: sudo apt install -y jq' >&2; exit 1; }

az account set --subscription "$SUBSCRIPTION_ID"
active_subscription=$(az account show --query id --output tsv)
[[ "$active_subscription" == "$SUBSCRIPTION_ID" ]] || {
  echo 'The active subscription is not the YETI workshop subscription.' >&2
  exit 1
}

# Ensures that the signed-in account can obtain a Microsoft Graph token.
az account get-access-token --resource https://graph.microsoft.com/ --output none

read -r -s -p 'Enter one temporary password for all 30 workshop accounts: ' password
echo

if (( ${#password} < 14 )); then
  echo 'Use a temporary password with at least 14 characters.' >&2
  exit 1
fi

read -r -p 'This resets yeti01 through yeti30. Type RESET-YETI to continue: ' confirmation
[[ "$confirmation" == 'RESET-YETI' ]] || {
  echo 'Cancelled. No passwords were changed.'
  exit 0
}

body=$(jq -nc --arg password "$password" '{passwordProfile:{password:$password,forceChangePasswordNextSignIn:false,forceChangePasswordNextSignInWithMfa:false}}')
trap 'unset password body confirmation' EXIT

for number in $(seq -w 1 30); do
  upn="yeti${number}@nvibes.de"

  if [[ "$DRY_RUN" == true ]]; then
    printf 'Dry run: would reset %s\n' "$upn"
    continue
  fi

  az rest \
    --method patch \
    --url "https://graph.microsoft.com/v1.0/users/${upn}" \
    --body "$body" \
    --output none

  printf 'Reset: %s\n' "$upn"
done

if [[ "$DRY_RUN" == true ]]; then
  echo 'Preview completed. No passwords were changed.'
else
  echo 'Completed: all 30 accounts use the password entered above without a forced password change.'
fi
