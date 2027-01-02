data "terraform_remote_state" "iam" {
  backend = "local"
  config = {
    path = "./iam/terraform.tfstate"
  }

}

module "vpc" {
  source                 = "git::https://github.com/fedinly/final.git//terraform/vpc"
  vpc_name               = var.vpc_name
  subnets                = var.k8s_subnets
  cidr_blocks_priv       = var.cidr_blocks_priv
  cidr_blocks_pub        = var.cidr_blocks_pub
  subnet_zones           = var.subnet_zones
  external_ips           = var.external_ips
  allowed_ips_for_master = var.allowed_ips_for_master
  #bucket                 = var.bucket
  #region                 = var.region
  cloud_id           = var.cloud_id
  folder_id          = var.folder_id
  k8s_pods_ipv4_cidr = var.k8s_pods_ipv4_cidr
  k8s_svcs_ipv4_cidr = var.k8s_svcs_ipv4_cidr
}
/*
module "k8s_cluster" {
  source       = "git::https://github.com/fedinly/final.git//terraform/k8s"
  k8s_cls_name = var.k8s_cls_name
  #env_name     = var.env_name
  network_id              = module.vpc.network_id
  k8s_workers_subnet_info = module.vpc.k8s_workers_subnet_info
  k8s_masters_subnet_info = module.vpc.k8s_masters_subnet_info
  subnet_zones            = var.subnet_zones
  folder_id               = var.folder_id
  service_account_id      = data.terraform_remote_state.iam.outputs.sa_id
  #node_service_account_name = var.node_service_account_name
  platform              = var.platform
  env_name_k8s          = var.env_name_k8s
  np_provider           = var.np_provider
  master_version        = var.master_version
  sa-k8s-clusters-agent = data.terraform_remote_state.iam.outputs.sa-k8s-clusters-agent
  sa-vpc-public-admin   = data.terraform_remote_state.iam.outputs.sa-vpc-public-admin
  sa-images-puller      = data.terraform_remote_state.iam.outputs.sa-images-puller
  sa-encrypterDecrypter = data.terraform_remote_state.iam.outputs.sa-encrypterDecrypter
  sa-k8s-cluster-api    = data.terraform_remote_state.iam.outputs.sa_id
  kms-key-id            = data.terraform_remote_state.iam.outputs.kms-key-id
  sg_internal           = module.vpc.sg_internal
  sg_k8s_worker         = module.vpc.sg_k8s_worker
  sg_k8s_master         = module.vpc.sg_k8s_master
  #sg_k8s_master_each    = module.vpc.sg_k8s_master_each
  node_groups           = var.node_groups
  depends_on            = [module.vpc]
}
*/
module "vms" {
  source = "git::https://github.com/fedinly/final.git//terraform/vms/terraform"
  folder_id = var.folder_id
  cloud_id  = var.cloud_id
  #security_group_ids = [module.vpc.sg_k8s_worker]
  vm_resources = var.vm_resources
  vm_subnet_info = module.vpc.vm_subnet_info
  #cluster_id = module.k8s_cluster.k8s_cluster_id
  /*
  work_subn_id = module.vpc.subnet_pub_details[1].id
  subnet_zone = module.vpc.subnet_pub_details[1].zone  
  cidr_block = module.vpc.subnet_pub_details[1].cidr_block
  #depends_on = [ module.k8s_cluster ]
  */
}
