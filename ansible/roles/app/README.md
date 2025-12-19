# 🚀 App Role

Ansible role for deploying the Cloud-1 application with Docker Compose.

## 📖 Description

This role clones the project repository, configures environment variables, and launches services using Docker Compose.

## ✅ Tasks

1. Configure GitHub in SSH known_hosts
2. Clone/update project repository
3. Copy `.env.example` to `.env` (manual editing required)
4. Launch services with Docker Compose

## ⚙️ Variables

See [`defaults/main.yml`](defaults/main.yml) for configurable variables:

- `app_user`: System user for the application (default: `kali`)
- `app_path`: Path where repository is cloned (default: `/home/kali/cloud-1`)
- `app_repo`: Git repository URL
- `app_branch`: Branch to deploy (default: `main`)

## 🔧 Environment Configuration

The role creates `.env` from `.env.example`. After first deployment:

```bash
# SSH into the VM
ssh kali@<VM_IP>

# Edit environment variables
vim /home/kali/cloud-1/services/.env

# Restart services
cd /home/kali/cloud-1/services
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
