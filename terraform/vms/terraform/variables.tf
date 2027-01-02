# ###cloud vars
# variable "vms_resources" {
#   description = "resourse config" 
# }
# variable "vms_metadata" {
#   description = "metadata"
# }

# variable "token" {
#   type        = string
#   description = "OAuth-token; https://cloud.yandex.ru/docs/iam/concepts/authorization/oauth-token"
# }

variable "cloud_id" {
  type        = string
  description = "https://cloud.yandex.ru/docs/resource-manager/operations/cloud/get-id"
}
variable "folder_id" {
  type        = string
  description = "https://cloud.yandex.ru/docs/resource-manager/operations/folder/get-id"
}

variable "subnet_zone" {
  type        = string
  default     = "ru-central1-a"
  description = "https://cloud.yandex.ru/docs/overview/concepts/geo-scope"
}
/*
variable "cidr_block" {
  type        = list(string)
  description = "https://cloud.yandex.ru/docs/vpc/operations/subnet-create"
}
variable "work_subn_id" {
  description = "Subnet parameters for VM"
  type = string
}

variable "security_group_ids" {
  type = list(string)
  description = "Security groups for VM"
}

variable "vpc_name" {
  type        = string
  default     = "work-net"
  description = "VPC network name"
}
variable "work_net" {
  type = string
  description = "Network id for VM"
}
*/

variable "vm_resources" {
  description = "Parameters of work VM"
  default     = {}
}
variable "soft" {
  type = list(string)
  default = [
      "sudo apt install -y software-properties-common"
    ]
  description = "Install soft on host"
}
variable "vm_subnet_info" {
  type = list(object({
    subnet_id = string
    zone      = string
  }))
  description = "From vpc output"
  default     = []
}
variable "vm_cidr_info" {
  type = list(object({
    cidr_block = string
    zone  = string
  }))
  description = "From vpc output"
  default     = []
}
variable "cluster_id" {
  type = string
  description = "From k8s cluster output"
  default = ""
}