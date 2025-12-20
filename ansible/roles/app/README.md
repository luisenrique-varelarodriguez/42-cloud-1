# 🚀 App Role

Ansible role for deploying the Cloud-1 application with Docker Compose.

## 📖 Description

This role copies the application files to the VM, configures environment variables, and launches services using Docker Compose.

## ✅ Tasks

1. Create application directory
2. Copy services directory to the VM using synchronize
3. Copy `.env.example` to `.env` if it doesn't exist (manual editing required)
4. Generate self-signed SSL certificates automatically if they don't exist
5. Launch services with Docker Compose

## ⚙️ Variables

See [`defaults/main.yml`](defaults/main.yml) for configurable variables:

- `app_user`: System user for the application (default: `kali`)
- `app_path`: Base path for the application (default: `/home/kali/cloud-1`)
- `docker_compose_path`: Path where Docker Compose files are located (default: `/home/kali/cloud-1/services`)

## 🔧 Environment Configuration

Environment variables are handled flexibly:

**Automatic generation (default):**
- If no `.env` file exists, it's created automatically from `.env.example`
- Contains default/placeholder values
- Should be customized after first deployment
- Perfect for quick testing and development

**Custom .env file:**
- Place your configured `.env` in `services/` before deployment
- It will be copied to the VM and used directly
- No need to edit after deployment
- Ideal for production with pre-configured secrets

**Editing after deployment:**
```bash
# SSH into the VM
ssh kali@<VM_IP>

# Edit environment variables
vim {{ docker_compose_path }}/.env

# Restart services
cd {{ docker_compose_path }}
docker compose restart
```

**Important**: Secrets are **never stored in git** - only `.env.example` is versioned.

## 🔐 SSL Certificates

SSL certificates are handled flexibly:

**Automatic generation (default):**
- If no certificates exist in `services/ssl/`, self-signed certificates are generated automatically
- Valid for 365 days with CN set to the VM's IP address
- Perfect for development and testing

**Custom certificates:**
- Place your own certificates in `services/ssl/` before deployment:
  - `sscert.crt` (certificate)
  - `sskey.key` (private key)
- They will be copied to the VM and used instead of auto-generated ones
- Ideal for production with Let's Encrypt or commercial certificates

## 📦 Dependencies

Defined in [`meta/main.yml`](meta/main.yml):

- `common` - Base system packages
- `geerlingguy.docker` - Docker and Docker Compose

## 💡 Usage

```yaml
- hosts: vm
  roles:
    - app
```

Dependencies are automatically applied when the role is used.
