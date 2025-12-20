# ☁️ Cloud-1: Automated Infrastructure Deployment

**Complete Infrastructure as Code solution for deploying web applications on Google Cloud Platform**

[![Terraform](https://img.shields.io/badge/Terraform-1.6+-623CE4?logo=terraform)](https://www.terraform.io/)
[![Ansible](https://img.shields.io/badge/Ansible-2.14+-EE0000?logo=ansible)](https://www.ansible.com/)
[![GCP](https://img.shields.io/badge/GCP-Cloud-4285F4?logo=google-cloud)](https://cloud.google.com/)
[![Docker](https://img.shields.io/badge/Docker-Compose-2496ED?logo=docker)](https://www.docker.com/)

## 📖 Overview

This project provides a **production-ready** automated deployment pipeline that provisions cloud infrastructure, configures servers, and deploys a complete web application stack - all with a single command.

### 🏗️ Architecture

```
┌─────────────────────────────────────────┐
│         Google Cloud Platform           │
│                                         │
│  ┌───────────────────────────────────┐  │
│  │      VM (Ubuntu 20.04 LTS)        │  │
│  │      IP: known after apply tf     │  │
│  │                                   │  │
│  │  ┌─────────────────────────────┐  │  │
│  │  │      Docker Services        │  │  │
│  │  │                             │  │  │
│  │  │  ┌──────┐     ┌──────────┐  │  │  │
│  │  │  │Nginx │     │WordPress │  │  │  │
│  │  │  │:80   │     │   :80    │  │  │  │
│  │  │  │:443  │     └──────────┘  │  │  │
│  │  │  └──────┘                   │  │  │
│  │  │                             │  │  │
│  │  │  ┌──────────┐   ┌────────┐  │  │  │
│  │  │  │phpMyAdmin│   │MariaDB │  │  │  │
│  │  │  │  :8080   │   │ :3306  │  │  │  │
│  │  │  └──────────┘   └────────┘  │  │  │
│  │  └─────────────────────────────┘  │  │
│  └───────────────────────────────────┘  │
│                   ↑                     │
│           Firewall Rules                │
│           - 80 (HTTP → HTTPS)           │
│           - 443 (HTTPS + SSL)           │
│           - 8080 (phpMyAdmin)           │
└─────────────────────────────────────────┘
                    │
            GCS Backend
            (State Storage)
```

### ✨ Features

- ✅ **One-Command Deployment** - Terraform + Ansible automation
- 🔐 **Secure by Default** - SSL/TLS, HTTP→HTTPS redirect, secrets in .env
- 📦 **Modular Design** - Reusable Terraform modules
- 🔄 **Remote State** - GCS backend with versioning & locking
- 🎭 **Best Practices** - Ansible roles, proper gitignore, no secrets in git
- 🐳 **Container Orchestration** - Docker Compose for easy management
- 📊 **Production Ready** - Monitoring-ready, scalable architecture

### 🛠️ Tech Stack

| Layer | Technology | Purpose |
|-------|------------|---------|
| **Infrastructure** | Terraform 1.6+ | Provision GCP resources |
| **Configuration** | Ansible 2.14+ | Configure servers & deploy apps |
| **Cloud** | Google Cloud Platform | Compute infrastructure |
| **Containers** | Docker + Compose | Application runtime |
| **Web Server** | Nginx | Reverse proxy & SSL termination |
| **Application** | WordPress latest | CMS |
| **Database** | MariaDB latest | Data persistence |
| **Admin** | phpMyAdmin latest | DB management UI |

---

## 🚀 Quick Start

### Prerequisites

- [Terraform](https://www.terraform.io/downloads) 1.6+
- [Ansible](https://docs.ansible.com/ansible/latest/installation_guide/intro_installation.html) 2.14+
- [Google Cloud SDK](https://cloud.google.com/sdk/docs/install) configured
- SSH key pair (`~/.ssh/google_compute_engine`)
- GCP project with Compute Engine API enabled

### Installation

```bash
# 1. Clone repository
git clone https://github.com/luisenrique-varelarodriguez/42-cloud-1.git
cd 42-cloud-1

# 2. Authenticate with Google Cloud
gcloud auth login
gcloud config set project YOUR-PROJECT-ID

# 3. Configure Terraform variables
cp terraform/terraform.tfvars.example terraform/terraform.tfvars
vim terraform/terraform.tfvars  # Edit with your values

# 4. Deploy everything (infrastructure + application)
./scripts/deploy.sh
```

That's it! Your application will be available at the displayed IP address.

---

## 📋 Configuration

### Required Variables

Edit `terraform/terraform.tfvars`:

```hcl
project_id            = "your-gcp-project-id"
service_account_email = "your-sa@project.iam.gserviceaccount.com"
```

### Optional Variables (with defaults)

```hcl
region       = "us-central1"        # GCP region
zone         = "us-central1-c"      # GCP zone
machine_type = "e2-medium"          # VM type
node_count   = 1                    # Number of VMs
disk_size    = 30                   # Disk size in GB
```

### Application Configuration

Environment variables are handled automatically:

**Option 1: Auto-generated (default)**
- If no `.env` exists, it's created automatically from `.env.example`
- Contains default values that should be customized
- Edit after deployment:

```bash
# SSH into the server
ssh kali@<VM_IP>

# Edit environment variables
vim /home/kali/cloud-1/services/.env

# Restart services
cd /home/kali/cloud-1/services
docker compose restart
```

**Option 2: Use your own .env**
- Place your configured `.env` in `services/` before deploying
- It will be copied to the VM automatically
- Perfect for production with pre-configured secrets

### SSL Certificates

SSL certificates are handled automatically:

**Option 1: Auto-generated (default)**
- Self-signed certificates are generated automatically on first deployment
- Valid for 365 days
- Browser will show security warning (expected)

**Option 2: Use your own certificates**
- Place your certificates in `services/ssl/` before deploying:
  - `services/ssl/sscert.crt` (certificate)
  - `services/ssl/sskey.key` (private key)
- They will be copied to the VM automatically
- Perfect for production with Let's Encrypt or commercial certificates

---

## 📂 Project Structure

```
cloud-1/
├── terraform/                      # Infrastructure as Code
│   ├── main.tf                     # Main configuration
│   ├── backend.tf                  # GCS remote state
│   ├── variables.tf                # Variable definitions
│   ├── outputs.tf                  # Output values
│   └── modules/                    # Reusable modules
│       ├── vm/                     # VM creation module
│       └── firewall/               # Firewall rules module
│
├── ansible/                        # Configuration Management
│   ├── playbook.yml                # Main playbook
│   ├── ansible.cfg                 # Ansible configuration
│   ├── requirements.yml            # External roles
│   ├── inventory/                  # Dynamic inventory
│   │   ├── hosts                   # Generated by Terraform
│   │   └── group_vars/             # Global variables
│   └── roles/                      # Custom roles
│       ├── common/                 # Base packages
│       └── app/                    # Application deployment
│
├── services/                       # Application stack
│   ├── docker-compose.yml          # Service orchestration
│   ├── .env.example                # Environment template
│   ├── nginx/                      # Nginx configuration
│   │   └── conf.d/
│   │       └── default.conf        # Reverse proxy + SSL
│   └── ssl/                        # SSL certificates (auto-generated)
│
├── scripts/                        # Automation scripts
│   ├── deploy.sh                   # Full deployment
│   ├── destroy.sh                  # Cleanup
│   └── generate-inventory.sh       # Ansible inventory
│
└── README.md                       # This file
```

---

## 🎯 Usage

### Deploy Infrastructure

```bash
# Full deployment (recommended)
./scripts/deploy.sh

# Or step by step:
cd terraform
terraform init
terraform plan
terraform apply
cd ..
./scripts/generate-inventory.sh
cd ansible
ansible-playbook playbook.yml
```

### Manage Services

```bash
# SSH into server
ssh kali@<VM_IP>

# View running containers
cd /home/kali/cloud-1/services
docker compose ps

# View logs
docker compose logs -f

# Restart services
docker compose restart

# Stop services
docker compose down

# Start services
docker compose up -d
```

### Destroy Infrastructure

```bash
./scripts/destroy.sh
```

---

## 🌐 Access Points

After deployment, access your services at:

- **WordPress**: `https://<VM_IP>` (redirects from HTTP)
- **phpMyAdmin**: `http://<VM_IP>:8080`

Get the IP address:
```bash
terraform -chdir=terraform output vm_public_ips
```

---

## 🔐 Security

### What's Protected

- ✅ SSL/TLS encryption (HTTPS)
- ✅ HTTP automatically redirects to HTTPS
- ✅ Self-signed certificates auto-generated per VM
- ✅ `.env` file not versioned (secrets safe)
- ✅ Terraform state in encrypted GCS bucket
- ✅ Service account with minimal permissions
- ✅ Firewall rules (only necessary ports)
- ✅ SSH key-based authentication

### Best Practices Implemented

- Secrets stored in `.env` (not in code)
- Remote state backend (team collaboration)
- Version control exclusions (`.gitignore`)
- Modular, reusable code
- Automated inventory generation
- Role-based Ansible structure

---

## 🔧 Advanced Configuration

### Remote State Backend

State is stored in Google Cloud Storage:

```bash
# Bucket: inception-474507-terraform-state
# Path: cloud-1/state/
# Features: Versioning + Locking enabled
```

View state:
```bash
gsutil ls gs://inception-474507-terraform-state/cloud-1/state/
```

### Scaling

```bash
# Deploy multiple VMs
terraform apply -var="node_count=3"
```

---

## 📊 Outputs

After deployment, Terraform provides:

```bash
terraform -chdir=terraform output
```

Available outputs:
- `vm_public_ips` - Public IP addresses
- `vm_names` - Instance names
- `ansible_inventory` - Generated inventory (sensitive)

---

## 🐛 Troubleshooting

### Common Issues

**SSH Connection Fails:**
```bash
# Check if key exists
ls -la ~/.ssh/google_compute_engine

# Generate if missing
ssh-keygen -t rsa -f ~/.ssh/google_compute_engine -C kali
```

**Terraform State Lock:**
```bash
# Force unlock if needed
terraform -chdir=terraform force-unlock <LOCK_ID>
```

**Ansible Role Not Found:**
```bash
# Install Galaxy roles
ansible-galaxy install -r ansible/requirements.yml
```

**Docker Services Not Starting:**
```bash
# SSH into server and check logs
ssh kali@<VM_IP>
cd /home/kali/cloud-1/services
docker compose logs
```

---

## 📚 Documentation

- [Terraform Docs](terraform/README.md) - Infrastructure provisioning
- [Ansible Docs](ansible/README.md) - Configuration management
- [Scripts Docs](scripts/README.md) - Automation scripts

---

## 🤝 Contributing

This project follows best practices for IaC and configuration management:

1. Test changes locally
2. Update documentation
3. Follow existing code style
4. Commit with meaningful messages

---

## 📄 License

MIT License - see [LICENSE](LICENSE) file

---

## 👤 Author

**Luis Enrique Varela**
- GitHub: [@luisenrique-varelarodriguez](https://github.com/luisenrique-varelarodriguez)
- Project: [42-cloud-1](https://github.com/luisenrique-varelarodriguez/42-cloud-1)

---

## 🎓 42 School Project

This is a project for **42 School** demonstrating:
- Infrastructure as Code with Terraform
- Configuration Management with Ansible
- Cloud computing on GCP
- Container orchestration
- DevOps automation
- Security best practices

---

Made with ❤️ at [42 School](https://www.42.fr/)
