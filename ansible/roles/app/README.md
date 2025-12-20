# 🚀 App Role

Ansible role for deploying the Cloud-1 application with Docker Compose.

## 📖 Description

This role copies the application files to the VM, configures environment variables, and launches services using Docker Compose.

## ✅ Tasks

1. Create application directory
2. Copy services directory to the VM using synchronize
3. Copy `.env.example` to `.env` if it doesn't exist (manual editing required)
4. Launch services with Docker Compose

## ⚙️ Variables

See [`defaults/main.yml`](defaults/main.yml) for configurable variables:

- `app_user`: System user for the application (default: `kali`)
- `app_path`: Base path for the application (default: `/home/kali/cloud-1`)
- `docker_compose_path`: Path where Docker Compose files are located (default: `/home/kali/cloud-1/services`)

## 🔧 Environment Configuration

The role creates `.env` from `.env.example` automatically. After first deployment:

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
