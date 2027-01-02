
locals {
  v_network_output = var.vm_subnet_info
  v_network_output_2 = var.vm_cidr_info
  subnet_list = zipmap([for subnet in local.v_network_output : subnet.zone], [for subnet in local.v_network_output: subnet.subnet_id])
  cidr_block = zipmap([for subnet in local.v_network_output_2 : subnet.zone], [for subnet in local.v_network_output_2: subnet.cidr_block])
  user-data = "${file("~/.ssh/id_ed25519.pub")}"
  m_network_output = var.vm_subnet_info
  master_subnet_list = zipmap([for subnet in local.m_network_output : subnet.zone], [for subnet in local.m_network_output: subnet.subnet_id])
  cluster_id = var.cluster_id
}
