locals {
  user-data = "${file("~/.ssh/id_ed25519.pub")}"
}
/*
#создаем облачную сеть
resource "yandex_vpc_network" "work-net" {
  name = "work-net"
}

#создаем подсеть
resource "yandex_vpc_subnet" "work_subn" {
  name           = "work-a"
  zone           = "ru-central1-a"
  network_id     = yandex_vpc_network.work-net.id
  v4_cidr_blocks = ["10.1.15.0/24"]
}
*/
# resource "yandex_vpc_gateway" "nat_gateway" {
#   folder_id = var.folder_id
#   name      = "gw"
#   shared_egress_gateway {}
# }

# resource "yandex_vpc_route_table" "rt" {
#   folder_id  = var.folder_id
#   name       = "rt"
#   network_id = yandex_vpc_network.mon-net.id

#   static_route {
#     destination_prefix = "0.0.0.0/0"
#     gateway_id         = yandex_vpc_gateway.nat_gateway.id
#   }
# }

#считываем данные об образе ОС
data "yandex_compute_image" "ubuntu" {
  family = "ubuntu-2404-lts"
}
variable "env" {
  type    = string
  default = "production" #создавать ли бастион
}

variable "external_acess_bastion" {
  type    = bool
  default = false #false true создавать ли бастион
}

#создаем/не создаем бастион
resource "yandex_compute_instance" "bastion" {
  count = alltrue([var.env == "production", var.external_acess_bastion]) ? 1 : 0

  connection {
    type        = "ssh"
    user        = "ubuntu"
    host        = self.network_interface.0.nat_ip_address #можно конечно и yandex_compute_instance.bastion["network_interface"][0]["nat_ip_address"] но не нужно!
    private_key = file("~/.ssh/id_ed25519")
    timeout     = "60s"
  }
  # provisioner "file" {
  #   source      = "./scripts"
  #   destination = "/tmp"
  # }
  # provisioner "remote-exec" {
  #   inline = [
  #     "chmod +x /tmp/scripts/script.sh",
  #     "/tmp/scripts/script.sh"
  #   ]
  # }

  name        = "bastion" #Имя ВМ в облачной консоли
  hostname    = "bastion" #формирует FDQN имя хоста, без hostname будет сгенрировано случаное имя.
  platform_id = "standard-v2"

  resources {
    cores = var.resources.cores
    memory = var.resources.memory
    core_fraction = var.resources.core_fraction
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu.image_id
      type     = var.disk_type
      size     = var.disk_size
    }
  }

  metadata = {
    ssh-keys = "ubuntu:${local.user-data}"
  }

  scheduling_policy { preemptible = true }

  network_interface {
    subnet_id = yandex_vpc_subnet.work_subn.id
    nat       = true
  }
  allow_stopping_for_update = true
}

#создаем ВМ во внутренней или внешней сети в зависимости от бастиона
resource "yandex_compute_instance" "work" {

  count = 1
  depends_on = [yandex_compute_instance.bastion]


  name        = "work-${count.index+1}" #Имя ВМ в облачной консоли
  hostname    = "work-${count.index+1}" #формирует FDQN имя хоста, без hostname будет сгенрировано случаное имя.
  platform_id = var.platform

  provisioner "local-exec" {
    command    = "eval $(ssh-agent) && cat ~/.ssh/id_ed25519 | ssh-add -"
    on_failure = continue #Продолжить выполнение terraform pipeline в случае ошибок

  }

  #Костыль!!! Даем ВМ 60 сек на первый запуск. Лучше выполнить это через wait_for port 22 на стороне ansible
  # # В случае использования cloud-init может потребоваться еще больше времени
  # provisioner "local-exec" {
  #   command = "sleep 60"
  # }
  provisioner "remote-exec" {
    inline = [
      "sudo apt install -y software-properties-common",
      "sudo add-apt-repository -y ppa:deadsnakes/ppa",
      "sudo apt-get update",
      "sudo apt-get install -y python3.12"
    ]
    connection {
      type        = "ssh"
      user        = "ubuntu"
      private_key = file("~/.ssh/id_ed25519")
      host        = self.network_interface.0.nat_ip_address
      timeout     = "120s"

      # bastion_host = yandex_compute_instance.bastion[0].network_interface.0.nat_ip_address
      # bastion_user = "ubuntu"
      # bastion_private_key = file("~/.ssh/id_ed25519")
    }
    
  }

  # Запуск ansible-playbook
  # provisioner "local-exec" {
  #   # without secrets
  #   command = "ANSIBLE_HOST_KEY_CHECKING=False ansible-playbook -i ${abspath(path.module)}/../../ansible/inventory/hosts.yml ${abspath(path.module)}/../../ansible/site.yml"

  #   #secrets pass
  #   #> nonsensitive(jsonencode( {for k,v in random_password.each: k=>v.result}))
  #   /*
  #     "{\"netology-develop-platform-web-0\":\"u(qzeC#nKjp*wTOY\",\"netology-develop-platform-web-1\":\"=pA12\\u0026C2eCl[Oe$9\"}"
  #   */
  #   # command = "ANSIBLE_HOST_KEY_CHECKING=False ansible-playbook -i ${abspath(path.module)}/for.ini ${abspath(path.module)}/test.yml --extra-vars '{\"secrets\": ${jsonencode({ for k, v in random_password.each : k => v.result })} }'"

  #   # for complex cases instead  --extra-vars "key=value", use --extra-vars "@some_file.json"

  #   on_failure  = continue #Продолжить выполнение terraform pipeline в случае ошибок
  #   environment = { ANSIBLE_HOST_KEY_CHECKING = "False" }
  #   #срабатывание триггера при изменении переменных
  # }
  
  resources {
    cores = var.resources.cores
    memory = var.resources.memory
    core_fraction = var.resources.core_fraction
  }
  

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu.image_id
      type     = var.disk_type
      size     = var.disk_size
    }
  }

  metadata = {
    ssh-keys = "ubuntu:${local.user-data}"
  }

  scheduling_policy { preemptible = var.preemptible }

  network_interface {
    subnet_id = var.work_subn.id
    nat       = length(yandex_compute_instance.bastion) > 0 ? false : true
  }
  allow_stopping_for_update = true
}



output "nat_ip_address" {
  value = [ yandex_compute_instance.work.0.network_interface.0.nat_ip_address ]
}
