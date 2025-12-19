# 🤖 Automation Scripts

This directory contains scripts to automate infrastructure deployment and management.

## 📜 Available Scripts

### 🚀 `deploy.sh`

Main script that automates the entire deployment process:

```bash
./scripts/deploy.sh
```

**Process:**
1. Verifies prerequisites (Terraform, Ansible)
2. Initializes Terraform
3. Generates and displays the plan
4. Requests confirmation
5. Applies infrastructure
6. Generates Ansible inventory automatically
7. Installs required Ansible roles
8. Executes configuration playbook
9. Displays created instances information

### 📋 `generate-inventory.sh`

Generates Ansible inventory from Terraform outputs:

```bash
./scripts/generate-inventory.sh
```

**Usage:**
- Runs automatically during `deploy.sh`
- Can be executed manually after Terraform changes
- Generates `ansible/inventory/hosts`

### 🗑️ `destroy.sh`

Destroys all infrastructure safely:

```bash
./scripts/destroy.sh
```

**Features:**
- Requests double confirmation to prevent accidental destruction
- Removes all VMs and GCP resources
- Cleans generated Ansible inventory

## 🔐 Environment Variables

### `TFVARS_FILE`

Specifies an alternative Terraform variables file:

```bash
TFVARS_FILE=envs/prod.tfvars ./scripts/deploy.sh
```

By default uses `terraform.tfvars` in the root directory.

## 📝 Examples

### Complete deployment

```bash
# Make sure you have your variables file
cp envs/terraform.tfvars.example terraform.tfvars
nano terraform.tfvars

# Run deployment
./scripts/deploy.sh
```

### Deployment with custom variables file

```bash
./scripts/deploy.sh
# When prompted, specify the file
```

### Regenerate inventory after changes

```bash
terraform apply
./scripts/generate-inventory.sh
```

### Destroy infrastructure

```bash
./scripts/destroy.sh
# Confirm with 'yes' then 'destroy'
```
