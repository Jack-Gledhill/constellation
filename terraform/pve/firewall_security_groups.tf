resource "proxmox_virtual_environment_cluster_firewall_security_group" "pve" {
  name    = "pve"
  comment = "Firewall rules for the Proxmox web UI and SSH"

  rule {
    comment = "Allow all from managers"
    log     = "warning"
    type    = "in"
    source  = "+" + proxmox_virtual_environment_firewall_ipset.managers.name
    action  = "ACCEPT"
  }
}
