# ☁️ **cloud-1** ☁️

This project automates the setup and management of cloud infrastructure on **Google Cloud Platform (GCP)** using Terraform and shell scripts. Here's a detailed explanation of what it does:

### 🛠️ **Overview**
The project contains **Terraform configurations** and scripts to:

- 🚀 Provision a **Virtual Machine (VM)** on GCP with flexible configuration.
- 🛠️ Install necessary software on the VM (Terraform, Google Cloud CLI).
- 🐳 Deploy a **Docker-based application** on the VM.

### 🔑 **Key Components**

#### 1. **Terraform Configuration**
- **`main.tf`**: Main infrastructure configuration with parameterized resources.
- **`terraform.tfvars`**: Project-specific variable values (not versioned for security).
- **`terraform.tfvars.example`**: Template for configuration variables.


#### 2. **Startup Script Variable**
Puedes definir la variable `startup_script_path` en tu configuración para pasarle un script de arranque personalizado a la VM. El script no está incluido en el repositorio; debes crearlo y definir la ruta en las variables de Terraform.

### 📋 **Prerequisites**

- 🧩 [Terraform](https://www.terraform.io/downloads.html) installed on your local machine.
- 🔧 **Google Cloud SDK** installed and configured.
- 🌐 A **GCP project** with the necessary permissions.
- 🔑 A **service account** with appropriate IAM roles.

### 🚀 **Setup**

1. **Clone the repository:**
   ```bash
   git clone https://github.com/MiguelTolino/cloud-1.git
   cd cloud-1
   ```

2. **Configure variables:**
   ```bash
   # Copy the example file
   cp terraform.tfvars.example terraform.tfvars
   
   # Edit with your values
   nano terraform.tfvars
   ```

3. **Required variables in `terraform.tfvars`:**
   ```hcl
   project_id            = "your-gcp-project-id"
   service_account_email = "your-service-account@project.iam.gserviceaccount.com"
   
   # Optional (with defaults)
   region      = "us-central1"
   zone        = "us-central1-c"
   node_count  = 1
   machine_type = "e2-micro"
   ```

4. **Place the service account key** (if using key file authentication):
   ```bash
   # Place your service account JSON key in the project root
   # Add to .env file or export as environment variable
   export GOOGLE_APPLICATION_CREDENTIALS="./cloud-1-key.json"
   ```

### ▶️ **Usage**

#### **Option 1: Using the launch script**
```bash
./launch-vm.sh
```

#### **Option 2: Manual Terraform commands**
```bash
# Initialize Terraform
terraform init

# Plan the deployment
terraform plan

# Apply the configuration
terraform apply

# Destroy when done
terraform destroy
```

#### **Option 3: Custom configuration**
```bash
# Use different variable values
terraform plan -var="node_count=3" -var="machine_type=e2-small"

# Use different environment file
terraform plan -var-file="staging.tfvars"
```

### 🌐 **Accessing the Application**

1. **Discover the IP Address**:
   ```bash
   # Get the external IP of your instance(s)
   gcloud compute instances list --filter="name~cloud-*" --format="table(name,EXTERNAL_IP)"
   
   # Or for a specific instance
   gcloud compute instances describe cloud-1 --zone=us-central1-c --format='get(networkInterfaces[0].accessConfigs[0].natIP)'
   ```

2. **Access WordPress**: Navigate to the discovered IP address. For example: `http://34.123.45.67`

3. **Access phpMyAdmin**: Navigate to the discovered IP address on port 8080. For example: `http://34.123.45.67:8080`

### 🔧 **Configuration Options**

The project now supports flexible configuration through variables:

| Variable | Description | Default | Required |
|----------|-------------|---------|----------|
| `project_id` | GCP Project ID | - | ✅ |
| `service_account_email` | Service account email | - | ✅ |
| `region` | GCP Region | `us-central1` | ❌ |
| `zone` | GCP Zone | `us-central1-c` | ❌ |
| `node_count` | Number of instances | `1` | ❌ |
| `machine_type` | Instance type | `e2-micro` | ❌ |
| `disk_size` | Boot disk size (GB) | `10` | ❌ |


### 📁 **Project Structure**

```
cloud-1/
├── main.tf                   # Main Terraform configuration (usa módulos)
├── variables.tf              # Definición de variables globales
├── outputs.tf                # Outputs globales
├── envs/                     # Variables y estado por entorno
│   ├── dev.tfvars
│   ├── prod.tfvars
│   ├── terraform.tfstate
│   ├── terraform.tfstate.backup
│   └── terraform.tfvars.example
├── modules/
│   ├── vm/                   # Módulo para instancias VM
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   └── firewall/             # Módulo para reglas de firewall
│       ├── main.tf
│       ├── variables.tf
│       └── outputs.tf
├── scripts/                  # (opcional) Carpeta para tu script de arranque personalizado
└── README.md                 # Documentación
```


### 📦 **Modules**

- **modules/vm/**: Define la infraestructura de las máquinas virtuales.
   - Variables: `project_id`, `region`, `zone`, `machine_type`, `node_count`, `disk_size`, `base_image`, `service_account_email`, `startup_script_path`
   - Output: Instancias VM creadas.

- **modules/firewall/**: Define reglas de firewall parametrizables.
   - Variables: `network`, `name`, `ports`, `target_tags`
   - Output: Nombre de la regla de firewall creada.

### 📤 **Outputs útiles**

Tras aplicar la infraestructura, puedes consultar:

- `vm_public_ips`: IP pública de las VMs creadas
- `vm_names`: Nombres de las VMs
- `vm_zones`: Zonas de las VMs
- `firewall_rule_name`: Nombre de la regla de firewall

### 🛡️ **Security Notes**

- 🔒 `terraform.tfvars` is excluded from version control
- 🔑 Service account keys should be handled securely
- 🌐 Firewall rules allow access on port 8080 from anywhere
- 🛡️ Shielded VM features are enabled for additional security
