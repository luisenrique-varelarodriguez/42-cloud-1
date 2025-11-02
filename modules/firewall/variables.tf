variable "network" {
  description = "Network name"
  type        = string
}

variable "name" {
  description = "Firewall rule name"
  type        = string
}

variable "ports" {
  description = "List of ports to allow"
  type        = list(string)
}

variable "target_tags" {
  description = "Target tags for the firewall rule"
  type        = list(string)
}
