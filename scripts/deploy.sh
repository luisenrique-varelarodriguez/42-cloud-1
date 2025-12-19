#!/usr/bin/env bash
set -euo pipefail

RED='\033[0;31m'; GREEN='\033[0;32m'; NC='\033[0m'
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT/terraform"

command -v terraform &>/dev/null || { echo -e "${RED}Terraform not found${NC}"; exit 1; }
command -v ansible-playbook &>/dev/null || { echo -e "${RED}Ansible not found${NC}"; exit 1; }
[ -f "${TFVARS_FILE:-terraform.tfvars}" ] || { echo -e "${RED}terraform.tfvars not found${NC}"; exit 1; }

echo -e "${GREEN}🚀 Deploying...${NC}"

terraform init -input=false
terraform plan -var-file="${TFVARS_FILE:-terraform.tfvars}" -out=tfplan
read -p "Apply? (y/N): " -n 1 -r; echo
[[ ! $REPLY =~ ^[Yy]$ ]] && { rm -f tfplan; exit 0; }
terraform apply tfplan && rm -f tfplan

terraform output -raw ansible_inventory > "$ROOT/ansible/inventory/hosts"
sleep 30
[ -f "$ROOT/ansible/requirements.yml" ] && ansible-galaxy install -r "$ROOT/ansible/requirements.yml" > /dev/null
cd "$ROOT/ansible" && ansible-playbook playbook.yml
cd "$ROOT/terraform" && terraform output
echo -e "\n${GREEN}✓ Done${NC}"
