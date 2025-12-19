# 📋 Ansible Inventory

This directory contains Ansible's dynamic inventory that is automatically generated from Terraform.

## 📂 Structure

- `hosts` - Dynamically generated inventory file (not versioned)
- `group_vars/` - Variables shared by host groups
  - `all.yml` - Global variables for all hosts

## 🔄 Inventory Generation

The inventory is generated automatically by running:

```bash
# From the project root directory
./scripts/generate-inventory.sh
```

Or as part of the complete deployment flow:

```bash
./scripts/deploy.sh
```

## 📄 Inventory Format

The `hosts` file follows Ansible's INI format and is generated from Terraform outputs.
