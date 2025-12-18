output "vm_public_ips" {
  description = "Public IP of the created VMs"
  value       = module.vm.google_compute_instance_cloud_vm[*].network_interface[0].access_config[0].nat_ip
}

output "vm_names" {
  description = "Names of the created VMs"
  value       = module.vm.google_compute_instance_cloud_vm[*].name
}

output "vm_zones" {
  description = "Zones of the created VMs"
  value       = module.vm.google_compute_instance_cloud_vm[*].zone
}

output "firewall_rule_name" {
  description = "Name of the created firewall rule"
  value       = module.firewall.firewall_rule_name
}

# Enhanced outputs for Ansible inventory generation
output "vm_instances" {
  description = "Structured data for all VM instances (for Ansible inventory)"
  value = [
    for idx, instance in module.vm.google_compute_instance_cloud_vm : {
      name = instance.name
      ip   = instance.network_interface[0].access_config[0].nat_ip
      zone = instance.zone
      id   = instance.id
      tags = instance.tags
    }
  ]
}

output "ansible_inventory" {
  description = "Ansible inventory format (INI)"
  sensitive   = true
  value = templatefile("${path.module}/templates/inventory.tpl", {
    vms      = module.vm.google_compute_instance_cloud_vm
    ssh_user = "kali"
    ssh_key  = "~/.ssh/google_compute_engine"
  })
}

output "project_info" {
  description = "GCP project information"
  value = {
    project_id = var.project_id
    region     = var.region
    zone       = var.zone
  }
}
