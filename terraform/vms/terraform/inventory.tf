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
  %{if length(yandex_compute_instance.bastion) > 0}
  ${i["name"]}   ansible_host=${i["network_interface"][0]["ip_address"]}
  %{else}
  ${i["name"]}   ansible_host=${i["network_interface"][0]["nat_ip_address"]}
  %{endif}
  %{endfor}
  %{endif}
  %{if length(yandex_compute_instance.bastion) > 0}
  [bastion]
  %{for i in yandex_compute_instance.bastion }
  ${i["name"]}   ansible_host=${i["network_interface"][0]["nat_ip_address"]}

  [all:vars]
  ansible_ssh_common_args='-o ProxyCommand="ssh -p 22 -W %h:%p -q ubuntu@${i["network_interface"][0]["nat_ip_address"]}"'
  %{endfor}
  %{endif}
  EOT
  filename = "${abspath(path.module)}/../ansible/inventory/for.ini"
}