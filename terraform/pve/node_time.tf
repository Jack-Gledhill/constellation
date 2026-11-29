locals {
  time_zone = "Europe/London"
}

resource "proxmox_virtual_environment_time" "time" {
  for_each = data.proxmox_virtual_environment_nodes.all.names

  node_name = each.value
  time_zone = local.time_zone
}
