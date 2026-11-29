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
/*
variable "cloud_id" {
  type        = string
  description = "https://cloud.yandex.ru/docs/resource-manager/operations/cloud/get-id"
}

variable "folder_id" {
  type        = string
  description = "https://cloud.yandex.ru/docs/resource-manager/operations/folder/get-id"
}

variable "default_zone" {
  type        = string
  default     = "ru-central1-a"
  description = "https://cloud.yandex.ru/docs/overview/concepts/geo-scope"
}
variable "default_cidr" {
  type        = list(string)
  default     = ["10.1.15.0/24"]
  description = "https://cloud.yandex.ru/docs/vpc/operations/subnet-create"
}

variable "vpc_name" {
  type        = string
  default     = "work-net"
  description = "VPC network name"
}
variable "work-net" {
  type = string
  description = "Network id for VM"
}
*/
variable "work-subn" {
  type = string
  description = "Subnet id for VM"
}
variable "resources" {
  type = object({
    cores = number
    memory = number
    core_fraction = number
  })
  default = {
      cores = 2
      memory = 4
      core_fraction = 20
  }
}
variable "disk_size" {
  type = number
  default = 20
}
variable "disk_type" {
  type = string
  default = "network-hdd"
}
/*variable "env" {
  type    = string
  default = "develop" 
}

variable "external_acess_bastion" {
  type    = bool
  default = true
}
*/
variable "platform" {
  type = string
  default = "standard-v2"
}
