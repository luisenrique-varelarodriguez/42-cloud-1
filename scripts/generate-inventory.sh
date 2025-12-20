#!/usr/bin/env bash
set -euo pipefail

RED='\033[0;31m'; GREEN='\033[0;32m'; NC='\033[0m'
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT/terraform"

[ -d .terraform ] || { echo -e "${RED}Run terraform init${NC}"; exit 1; }
terraform output -raw ansible_inventory > "$ROOT/ansible/inventory/hosts" || { echo -e "${RED}Run terraform apply${NC}"; exit 1; }
cat "$ROOT/ansible/inventory/hosts"
echo -e "\n${GREEN}✓ Inventory generated${NC}"
