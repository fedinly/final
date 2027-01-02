/*
variable "public_key" {
  type    = string
  default = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAINr3q4XMUJOIlOWLSTiBku/QtmX2t4qtGtIaZW+wy52V fedinly@gmail.com"
}
*/
variable "cloud_id" {
  type        = string
  description = "https://cloud.yandex.ru/docs/resource-manager/operations/cloud/get-id"
}
variable "folder_id" {
  type        = string
  description = "https://cloud.yandex.ru/docs/resource-manager/operations/folder/get-id"
}
variable "subnet_zones" {
  type        = list(string)
  default     = []
  description = "Subnet Zones using in project"
}
/*
variable "db_subnet_zones" {
  type        = list(string)
  default     = []
}
variable "db_name" {
  type        = string
}
variable "db_user_name" {
  type        = string
}
variable "db_user_pass" {
  type        = string
}
variable "db_protect" {
  type        = string
  default     = "DELETION_PROTECTION_MODE_ENABLED" 
}
variable "ha" {
  type        = bool
}
*/
variable "vpc_name" {
  type        = string
  default     = "diplom-net"
  description = "Net name for k8s"
}
variable "cidr_blocks_priv" {
  type        = list(string)
  description = "CIDR blocks for private subnet"
}
variable "cidr_blocks_pub" {
  type        = list(string)
  description = "CIDR blocks for public subnet"
}
variable "external_ips" {
  type = map(list(object(
    {
      name = string,
      zone = string
    }))
  )
  description = "External IPs for project"
}
variable "service_account_name" {
  type        = string
  description = "Service account for k8s cluster"
}
#variable "node_service_account_name" {
#type = string
#}
variable "kms_provider_key_name" {
  type        = string
  description = "KMS key name"
}
variable "np_provider" {
  type        = string
  default     = "CALICO"
  description = "Network policy provider for k8s"
}
variable "env_name_k8s" {
  type        = string
  default     = "K8S"
  description = "Environment"
}
variable "platform" {
  type        = string
  description = "Platform for k8s hosts"
}
variable "k8s_subnets" {
  description = "Subnets for k8s"
  type = map(list(object(
    {
      name = string,
      zone = string,
      cidr = list(string)
    }))
  )
}
/*
variable "db_subnets" {
  description = "Subnets for MySQL Cls"
  type        = map(list(object(
    {
      name    = string,
      zone    = string,
      cidr    = list(string)
    }))
  )
}
*/
variable "master_region" {
  type        = string
  default     = "ru-central1"
  description = "Region for regional k8s master"
}
variable "master_version" {
  type        = string
  description = "Version of k8s master in cluster"
}
variable "master_public_ip" {
  description = "Boolean flag. When true, Kubernetes master will have a external ipv4 address."
  type        = bool
  default     = true
}
variable "allowed_ips_for_master" {
  type        = list(string)
  default     = ["0.0.0.0/0"]
  description = "Allowed external IPs to connect to k8s cluster"
}
variable "k8s_cls_name" {
  type        = string
  default     = "k8s-cluster"
  description = "Cluster  name"
}
variable "bucket" {
  type        = string
  description = "sS3 bucket name"
}
variable "region" {
  type        = string
  default     = "ru-central1"
  description = "Region parameter using in  bucket"
}
variable "node_groups" {
  description = "Parameters of Kubernetes node groups."
  default     = {}
}
variable "k8s_pods_ipv4_cidr" {
  type        = string
  description = "IP for k8s pods addresses"
  default     = "10.112.0.0/16"
}
variable "k8s_svcs_ipv4_cidr" {
  type        = string
  description = "IP for k8s service addresses"
  default     = "10.96.0.0/16"
}
variable "vm_resources" {
  description = "Parameters of work vm"
  default     = {}
}