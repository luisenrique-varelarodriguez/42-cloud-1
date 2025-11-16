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
