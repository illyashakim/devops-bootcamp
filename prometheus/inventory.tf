resource "local_file" "ansible_inventory" {
  filename = "${path.module}/inventory.ini"
  content  = <<-EOT
    [nodes]
    node1 ansible_host=${module.node1.public_ip}
    node2 ansible_host=${module.node2.public_ip}
  EOT
}
