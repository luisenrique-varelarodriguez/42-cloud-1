[vm]
%{~ for instance in vms ~}
${instance.name} ansible_host=${instance.network_interface[0].access_config[0].nat_ip} ansible_user=${ssh_user} ansible_ssh_private_key_file=${ssh_key} ansible_ssh_common_args='-o StrictHostKeyChecking=no -o ForwardAgent=yes' ansible_pipelining=false
%{~ endfor ~}
