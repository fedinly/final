/*
output "k8s_cluster_id" {
  value = module.k8s_cluster.k8s_cluster_id
}
/*
output "k8s_subnet_worker" {
  value = module.vpc.k8s_workers_subnet_info
}
output "k8s_subnet_master" {
  value = module.vpc.k8s_masters_subnet_info
}
output "vm_cidr_info" {
  value = module.vpc.vm_cidr_info
}
output "vm_subnet_info" {
  value = module.vpc.vm_subnet_info
}
/*
output "subnet_pub_cidr_block" {
  value = module.vpc.subnet_pub_details[0].cidr_block
}
output "subnet_pub_zone" {
  value = module.vpc.subnet_pub_details[0].zone
}
output "subnet_pub_id" {
  value = module.vpc.subnet_pub_details[0].id
}
output "vm_ext_ip" {
  value = module.vms.nat_ip_address
}
*/