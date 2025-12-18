# 🏗️ Terraform Infrastructure

Este directorio contiene toda la configuración de infraestructura como código (IaC) para desplegar en Google Cloud Platform.

## 📂 Estructura

```
terraform/
├── main.tf                    # Configuración principal (provider, módulos)
├── backend.tf                 # Configuración de estado remoto (GCS)
├── variables.tf               # Definición de variables de entrada
├── outputs.tf                 # Outputs exportados (IPs, inventarios, etc)
├── terraform.tfvars          # Valores de variables (no versionado)
├── terraform.tfvars.example  # Plantilla de variables
│
├── modules/                   # Módulos reutilizables
│   ├── vm/                   # Módulo de VMs
│   └── firewall/             # Módulo de reglas de firewall
│
├── templates/                 # Templates para outputs
│   └── inventory.tpl         # Template para inventario Ansible
│
└── environments/              # Configuraciones por entorno
    └── (archivos .tfvars)
```

## 🚀 Uso

### Desde este directorio

```bash
# Inicializar
terraform init

# Planificar cambios
terraform plan

# Aplicar infraestructura
terraform apply

# Destruir todo
terraform destroy
```

### Desde la raíz del proyecto

Usa los scripts de automatización:

```bash
# Deployment completo (Terraform + Ansible)
./scripts/deploy.sh

# Solo destruir infraestructura
./scripts/destroy.sh

# Generar inventario de Ansible
./scripts/generate-inventory.sh
```

## 📋 Configuración

1. **Copia el archivo de ejemplo:**
   ```bash
   cp terraform.tfvars.example terraform.tfvars
   ```

2. **Edita las variables:**
   ```bash
   nano terraform.tfvars
   ```

3. **Variables requeridas:**
   - `project_id`: ID del proyecto GCP
   - `service_account_email`: Email de la service account

## 🔐 Backend Remoto

El estado de Terraform se almacena en Google Cloud Storage:

- **Bucket**: `inception-474507-terraform-state`
- **Path**: `cloud-1/state/`
- **Versionado**: Habilitado
- **Locking**: Automático

### Ventajas
- ✅ Estado compartido entre el equipo
- ✅ Historial de versiones
- ✅ Backup automático
- ✅ State locking para evitar conflictos

## 📤 Outputs

Los outputs están configurados para integrarse con Ansible:

- `vm_public_ips`: IPs públicas de las VMs
- `vm_names`: Nombres de las VMs
- `ansible_inventory`: Inventario en formato INI (sensible)
- `vm_instances`: Datos estructurados de todas las VMs

## 🔧 Módulos

### Módulo VM (`modules/vm/`)
Crea instancias de Compute Engine con:
- Ubuntu 20.04 LTS
- Disco configurable
- Service account configurada
- Tags para firewall

### Módulo Firewall (`modules/firewall/`)
Crea reglas de firewall para:
- HTTP (80)
- HTTPS (443)
- Aplicaciones custom (8080)

## 📚 Más información

Ver la [documentación principal](../README.md) del proyecto.
