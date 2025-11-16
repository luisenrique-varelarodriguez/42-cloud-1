variable "startup_script_path" {
  description = "Path to the startup script for the VM"
  type        = string
  default     = ""
}

variable "project_id" {
  description = "GCP Project ID"
  type        = string
}

variable "region" {
  description = "GCP Region"
  type        = string
}

variable "zone" {
  description = "GCP Zone"
  type        = string
}

variable "machine_type" {
  description = "Machine type for instances"
  type        = string
}

variable "node_count" {
  description = "Number of instances to create"
  type        = number
}

variable "disk_size" {
  description = "Boot disk size in GB"
  type        = number
}

variable "base_image" {
  description = "Base image to use"
  type        = string
}

variable "service_account_email" {
  description = "Service account email for instances"
  type        = string
}
