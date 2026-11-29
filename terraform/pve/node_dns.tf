locals {
  dns_servers = [
    "10.10.1.1"
  ]
}

resource "proxmox_virtual_environment_dns" "dns" {
  for_each = data.proxmox_virtual_environment_nodes.all.names

  node_name = each.value
  domain    = local.domain

  servers = local.dns_servers
}
