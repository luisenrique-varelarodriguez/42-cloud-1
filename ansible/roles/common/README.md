# 🔧 Common Role

Base system configuration for all servers.

## 📖 Description

Installs essential system packages required for application deployment.

## ✅ Tasks

- Updates APT package cache
- Installs base packages: `git`, `python3-pip`, `curl`, `wget`, `vim`, `htop`

## ⚙️ Variables

See [`defaults/main.yml`](defaults/main.yml):

- `common_packages`: List of packages to install
- `apt_cache_valid_time`: APT cache validity in seconds (default: 3600)

## 💡 Usage

```yaml
- hosts: all
  roles:
    - common
```
