output "vm_public_ips" {
  description = "Public IPs of the VMs"
  value       = module.vm.google_compute_instance_cloud_vm[*].network_interface[0].access_config[0].nat_ip
}

output "vm_names" {
  description = "Names of the VMs"
  value       = module.vm.google_compute_instance_cloud_vm[*].name
}

# Ansible inventory generation
output "ansible_inventory" {
  description = "Ansible inventory in INI format"
  sensitive   = true
  value = join("\n", concat(
    ["[vm]"],
    [
      for instance in module.vm.google_compute_instance_cloud_vm :
      "${instance.name} ansible_host=${instance.network_interface[0].access_config[0].nat_ip} ansible_user=kali ansible_ssh_private_key_file=~/.ssh/google_compute_engine ansible_ssh_common_args='-o StrictHostKeyChecking=no -o ForwardAgent=yes' ansible_pipelining=false"
    ]
  ))
}
