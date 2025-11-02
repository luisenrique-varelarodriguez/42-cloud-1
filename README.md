
# ☁️ **cloud-1** ☁️

This project automates the setup and management of cloud infrastructure on **Google Cloud Platform (GCP)** using Terraform. Here’s a detailed explanation of what it does:

### 🛠️ **Overview**
The project contains **Terraform configurations** to:

- 🚀 Provision a **Virtual Machine (VM)** on GCP with flexible configuration.
- 🐳 Deploy a **Docker-based application** on the VM (using a custom startup script).

### 🔑 **Key Components**

#### 1. **Terraform Configuration**
- **`main.tf`**: Main infrastructure configuration with parameterized resources.
- **`terraform.tfvars`**: Project-specific variable values (not versioned for security).
- **`terraform.tfvars.example`**: Template for configuration variables.

#### 2. **Startup Script Variable**
You can define the variable `startup_script_path` in your configuration to provide a custom startup script for the VM. The script itself is not included in the repository; you must create it and set its path in your Terraform variables.

### 📋 **Prerequisites**

- 🧩 [Terraform](https://www.terraform.io/downloads.html) installed on your local machine.
- 🔧 **Google Cloud SDK** installed and configured.
- 🌐 A **GCP project** with the necessary permissions.
- 🔑 A **service account** with appropriate IAM roles.

### 🚀 **Setup**

1. **Clone the repository:**
   ```bash
   git clone https://github.com/luisenrique-varelarodriguez/42-cloud-1.git
   cd 42-cloud-1
   ```

2. **Configure variables:**
   ```bash
   # Copy the example file
   cp envs/terraform.tfvars.example terraform.tfvars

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

#### **Manual Terraform commands**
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

#### **Custom configuration**
```bash
# Use different variable values
terraform plan -var="node_count=3" -var="machine_type=e2-small"

# Use different environment file
terraform plan -var-file="envs/prod.tfvars"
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

The project supports flexible configuration through variables:

| Variable                | Description             | Default         | Required |
|-------------------------|------------------------ |-----------------|----------|
| `project_id`            | GCP Project ID          | -               | ✅       |
| `service_account_email` | Service account email   | -               | ✅       |
| `region`                | GCP Region              | `us-central1`   | ❌       |
| `zone`                  | GCP Zone                | `us-central1-c` | ❌       |
| `node_count`            | Number of instances     | `1`             | ❌       |
| `machine_type`          | Instance type           | `e2-micro`      | ❌       |
| `disk_size`             | Boot disk size (GB)     | `10`            | ❌       |
| `startup_script_path`   | Path to startup script  | (your value)    | ❌       |

### 📁 **Project Structure**

```
cloud-1/
├── main.tf                   # Main Terraform configuration (uses modules)
├── variables.tf              # Global variable definitions
├── outputs.tf                # Global outputs
├── envs/                     # Environment-specific variables and state
│   ├── prod.tfvars
│   ├── terraform.tfvars.example
├── modules/
│   ├── vm/                   # VM module
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   └── firewall/             # Firewall module
│       ├── main.tf
│       ├── variables.tf
│       └── outputs.tf
└── README.md                 # Documentation
```

### 📦 **Modules**

- **modules/vm/**: Defines VM infrastructure.
   - Variables: `project_id`, `region`, `zone`, `machine_type`, `node_count`, `disk_size`, `base_image`, `service_account_email`, `startup_script_path`
   - Output: Created VM instances.

- **modules/firewall/**: Defines parameterized firewall rules.
   - Variables: `network`, `name`, `ports`, `target_tags`
   - Output: Created firewall rule name.

### 📤 **Useful Outputs**

After applying the infrastructure, you can check:

- `vm_public_ips`: Public IPs of created VMs
- `vm_names`: Names of created VMs
- `vm_zones`: Zones of created VMs
- `firewall_rule_name`: Name of the created firewall rule

### 🛡️ **Security Notes**

- 🔒 `terraform.tfvars` is excluded from version control
- 🔑 Service account keys should be handled securely
- 🌐 Firewall rules allow access on port 8080 from anywhere
- 🛡️ Shielded VM features are enabled for additional security
