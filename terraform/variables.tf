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

variable "startup_script_path" {
  description = "Path to the startup script for the VM"
  type        = string
  default     = ""
}
variable "machine_type" {
  description = "Machine type for instances"
  type        = string
  default     = "e2-micro"
}

variable "node_count" {
  description = "Number of instances to create"
  type        = number
  default     = 1
}

variable "disk_size" {
  description = "Boot disk size in GB"
  type        = number
  default     = 10
}

variable "base_image" {
  description = "Ubuntu image to use"
  type        = string
  default     = "projects/ubuntu-os-cloud/global/images/ubuntu-2004-focal-v20240830"
}

variable "service_account_email" {
  description = "Service account email for instances"
  type        = string
}
