resource "yandex_compute_instance" "work" {
  for_each    = var.vm_resources
  name        = each.key
  hostname        = each.key
  description = lookup(each.value, "description", null)
  #depends_on  = [yandex_compute_instance.bastion]
  platform_id = lookup(each.value, "platform_id", null)
  zone = lookup(each.value, "zone", null)
  resources {
      memory        = lookup(each.value, "memory", 4)
      cores         = lookup(each.value, "cores", 2)
      core_fraction = lookup(each.value, "core_fraction", 20)
  }  
  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu.image_id
      type = lookup(each.value, "boot_disk_type", "network-ssd")
      size = lookup(each.value, "boot_disk_size", 10)
    }  
  }
  network_interface {
    nat                = lookup(each.value, "nat", true)
    subnet_id          = lookup(local.master_subnet_list, each.value["zone"])
    #security_group_ids = var.security_group_ids
    #ip_address         = lookup(local.cidr_block, "zone")
  }    
  scheduling_policy {
    preemptible = lookup(each.value, "preemptible", true)
  }
  metadata = {
    ssh-keys = "ubuntu:${local.user-data}"
  }
    #Добавление ПРИВАТНОГО ssh ключа в ssh-agent
  provisioner "local-exec" {
    command    = "eval $(ssh-agent) && cat ~/.ssh/id_ed25519 | ssh-add -"
    on_failure = continue #Продолжить выполнение terraform pipeline в случае ошибок

  }
  
  provisioner "remote-exec" {
    inline = var.soft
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
  
}