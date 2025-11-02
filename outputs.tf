output "vm_public_ips" {
	description = "IP pública de las VMs creadas"
	value       = module.vm.google_compute_instance_cloud_vm[*].network_interface[0].access_config[0].nat_ip
}

output "vm_names" {
	description = "Nombres de las VMs creadas"
	value       = module.vm.google_compute_instance_cloud_vm[*].name
}

output "vm_zones" {
	description = "Zonas de las VMs creadas"
	value       = module.vm.google_compute_instance_cloud_vm[*].zone
}

output "firewall_rule_name" {
	description = "Nombre de la regla de firewall creada"
	value       = module.firewall.firewall_rule_name
}
