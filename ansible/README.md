
# Ansible for VM Deployment

This directory contains the configuration and Ansible playbooks to deploy infrastructure and services on an Ubuntu VM.

## Structure
- `inventory.ini`: Inventory file with the VM's public IP.
- `playbook.yml`: Main playbook that installs dependencies, clones the repository, copies files, and launches the infrastructure using Docker Compose.
- `requirements.yml`: External roles required (e.g., Docker).
- `roles/`: Custom roles to install packages, configure Docker, and deploy the application.

## Prerequisites
- SSH access to the VM and your key configured.
- Ansible installed on your local machine.
- Create the `services/.env` file from `services/.env.example` and customize the required variables:
  ```sh
  cp ../services/.env.example ../services/.env
  # Edit ../services/.env with your credentials and configuration
  ```

## Usage
1. Edit `inventory.ini` and set your VM's public IP in the `ansible_host` field.
2. Install the required roles:
   ```sh
   ansible-galaxy install -r requirements.yml
   ```
3. Run the playbook:
   ```sh
   ansible-playbook -i inventory.ini playbook.yml
   ```

## Notes
- The playbook copies the `.env` file and SSL certificates to the VM.
- The infrastructure is launched using Docker Compose on the VM.
- If the `services/.env` file is missing, the deployment will fail.

## Example `inventory.ini`
```ini
[vm]
vm ansible_host=YOUR_IP ansible_user=ubuntu ansible_ssh_private_key_file=~/.ssh/google_compute_engine
```
