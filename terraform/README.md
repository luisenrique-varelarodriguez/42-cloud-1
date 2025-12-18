# 🏗️ Terraform Infrastructure

This directory contains all Infrastructure as Code (IaC) configuration for deployment on Google Cloud Platform.

## 📂 Structure

```
terraform/
├── main.tf                    # Main configuration (provider, modules)
├── backend.tf                 # Remote state configuration (GCS)
├── variables.tf               # Input variable definitions
├── outputs.tf                 # Exported outputs (IPs, Ansible inventory)
├── terraform.tfvars           # Variable values (not versioned)
├── terraform.tfvars.example   # Variable template
├── README.md                  # This documentation
│
├── modules/                   # Reusable modules
│   ├── vm/                    # VM module
│   └── firewall/              # Firewall rules module
│
└── environments/              # Environment-specific configurations
    └── (.tfvars files)
```

## 🚀 Usage

### From this directory

```bash
# Initialize
terraform init

# Plan changes
terraform plan

# Apply infrastructure
terraform apply

# Destroy everything
terraform destroy
```

### From project root

Use automation scripts:

```bash
# Complete deployment (Terraform + Ansible)
./scripts/deploy.sh

# Destroy infrastructure only
./scripts/destroy.sh

# Generate Ansible inventory
./scripts/generate-inventory.sh
```

## 📋 Configuration

### Authentication
The project uses your Google Cloud account credentials:

```bash
# Authenticate with your account
gcloud auth login

# Set project
gcloud config set project inception-474507

# Verify authentication
gcloud auth list
```

### Variables
1. **Copy the example file:**
   ```bash
   cp terraform.tfvars.example terraform.tfvars
   ```

2. **Edit the variables:**
   ```bash
   nano terraform.tfvars
   ```

3. **Required variables:**
   - `project_id`: GCP project ID
   - `service_account_email`: Service account email

4. **Optional variables** (with default values):
   - `region`: GCP region (default: us-central1)
   - `zone`: GCP zone (default: us-central1-c)
   - `machine_type`: Machine type (default: e2-medium)
   - `node_count`: Number of VMs (default: 1)
   - `disk_size`: Disk size in GB (default: 30)

## 🔐 Remote Backend

Terraform state is stored in Google Cloud Storage:

- **Bucket**: `inception-474507-terraform-state`
- **Path**: `cloud-1/state/`
- **Versioning**: Enabled
- **Locking**: Automatic

### Bucket creation (already configured)
```bash
# Create bucket
gsutil mb -p inception-474507 -l us-central1 gs://inception-474507-terraform-state

# Enable versioning
gsutil versioning set on gs://inception-474507-terraform-state
```

### Benefits
- ✅ Shared state across the team
- ✅ Version history for rollback
- ✅ Automatic backup
- ✅ State locking to prevent conflicts
- ✅ No sensitive information versioned in git

## 📤 Outputs

Essential outputs configured:

- `vm_public_ips`: Public IPs of created VMs
- `vm_names`: Names of created VMs
- `ansible_inventory`: Inventory in INI format for Ansible (marked as sensitive)

## 🔧 Modules

### VM Module (`modules/vm/`)
Creates Compute Engine instances with:
- Ubuntu 20.04 LTS
- Configurable disk
- Configured service account
- Firewall tags

### Firewall Module (`modules/firewall/`)
Creates firewall rules for:
- HTTP (80)
- HTTPS (443)
- Custom applications (8080)

## 📚 More Information

See the [main documentation](../README.md) of the project.
