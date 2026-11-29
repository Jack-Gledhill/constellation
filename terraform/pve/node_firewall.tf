resource "proxmox_virtual_environment_firewall_rules" "node_management" {
  for_each  = data.proxmox_virtual_environment_nodes.all.names
  node_name = each.value

  rule {
    security_group = proxmox_virtual_environment_cluster_firewall_security_group.pve.name
    source         = "+" + proxmox_virtual_environment_firewall_ipset.managers.name
    comment        = "Allow LAN access to management services"
    iface          = "vmbr0"
  }
}

resource "proxmox_node_firewall" "all" {
  depends_on = [proxmox_virtual_environment_firewall_rules.node_management]
  for_each   = data.proxmox_virtual_environment_nodes.all.names

  node_name = each.value
  enabled   = true
  ndp       = false # Only used by IPv6
  nftables  = false # This is currently a tech preview
  nosmurfs  = true

  log_level_in        = "warning"
  log_level_out       = "warning"
  log_level_forward   = "warning"
  smurf_log_level     = "warning"
  tcp_flags_log_level = "warning"
}
