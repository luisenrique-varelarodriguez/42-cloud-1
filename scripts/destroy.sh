#!/usr/bin/env bash
set -euo pipefail

RED='\033[0;31m'; GREEN='\033[0;32m'; NC='\033[0m'
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT/terraform"

echo -e "${RED}⚠️  Destroy ALL infrastructure${NC}"
read -p "Type 'yes': " -r; [[ ! $REPLY == "yes" ]] && exit 0
read -p "Type 'destroy': " -r; [[ ! $REPLY == "destroy" ]] && exit 0
terraform destroy -auto-approve && rm -f "$ROOT/ansible/inventory/hosts"
echo -e "${GREEN}✓ Done${NC}"
