# resource "local_file" "hosts_templatefile" {
#   content = templatefile("${path.module}/hosts.tftpl",

#   { mon = yandex_compute_instance.mon })

#   filename = "${abspath(path.module)}/../../ansible/inventory/hosts.yml"
# }


resource "local_file" "hosts_for" {
  content =  <<-EOT
  %{if length(yandex_compute_instance.work) > 0}
  [workflow]
  %{for i in yandex_compute_instance.work }
  ${i["name"]}   ansible_host=${i["network_interface"][0]["nat_ip_address"]}
  %{endfor}
  %{endif}
  EOT
  filename = "${abspath(path.module)}/../ansible/inventory/for.ini"
}

resource "local_file" "vars_yaml" {
  filename = "${abspath(path.module)}/../ansible/group_vars/main.yml"
  content =  <<-EOT
    ---
    play_name: monitoring_provision
    yc_config_user: ubuntu
    yc_cloud_id: ${var.cloud_id}
    yc_folder_id: ${var.folder_id}
    yc_compute_default_zone: ${var.subnet_zone}
    yc_cluster_id: ${var.cluster_id}

  EOT
}
