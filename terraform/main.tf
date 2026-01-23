# This code is compatible with Terraform 4.25.0 and versions that are backwards compatible to 4.25.0.
# For information about validating this Terraform code, see https://developer.hashicorp.com/terraform/tutorials/gcp-get-started/google-cloud-platform-build#format-and-validate-the-configuration

# Provider configuration
provider "google" {
  project = var.project_id
  region  = var.region
  zone    = var.zone
}

module "vm" {
  source                = "./modules/vm"
  project_id            = var.project_id
  region                = var.region
  zone                  = var.zone
  machine_type          = var.machine_type
  node_count            = var.node_count
  disk_size             = var.disk_size
  base_image            = var.base_image
  service_account_email = var.service_account_email
  startup_script_path   = var.startup_script_path
}

module "firewall" {
  source      = "./modules/firewall"
  name        = var.firewall_name
  network     = var.firewall_network
  ports       = var.firewall_ports
  target_tags = var.firewall_target_tags
}
