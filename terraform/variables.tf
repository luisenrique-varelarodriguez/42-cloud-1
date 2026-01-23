variable "project_id" {
  description = "GCP Project ID"
  type        = string
}

variable "region" {
  description = "GCP Region"
  type        = string
  default     = "us-central1"
}

variable "zone" {
  description = "GCP Zone"
  type        = string
  default     = "us-central1-c"
}

variable "vm_startup_script_path" {
  description = "Path to the startup script for the VM"
  type        = string
  default     = ""
}
variable "vm_machine_type" {
  description = "Machine type for instances"
  type        = string
  default     = "e2-micro"
}

variable "vm_node_count" {
  description = "Number of instances to create"
  type        = number
  default     = 1
}

variable "vm_disk_size" {
  description = "Boot disk size in GB"
  type        = number
  default     = 10
}

variable "vm_base_image" {
  description = "Ubuntu image to use"
  type        = string
  default     = "projects/ubuntu-os-cloud/global/images/ubuntu-2004-focal-v20240830"
}

variable "vm_service_account_email" {
  description = "Service account email for instances"
  type        = string
}

variable "firewall_name" {
  description = "Name of the firewall rule"
  type        = string
  default     = "allow-web-services"
}

variable "firewall_network" {
  description = "Network to apply the firewall rule"
  type        = string
  default     = "default"
}

variable "firewall_ports" {
  description = "Ports to allow in the firewall rule"
  type        = list(string)
  default     = ["80", "443", "8080"]
}

variable "firewall_target_tags" {
  description = "Target tags for the firewall rule"
  type        = list(string)
  default     = ["allow-web-services"]
}
