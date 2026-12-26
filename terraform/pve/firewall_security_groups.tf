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

  rule {
    comment = "Allow NFS clients from the LAN"
    log     = "warning"
    type    = "in"
    dport   = "2049"
    source  = "+" + proxmox_virtual_environment_firewall_ipset.lan.name
    action  = "accept"
  }
}

resource "proxmox_virtual_environment_cluster_firewall_security_group" "kubernetes" {
  name    = "kubernetes"
  comment = "Standard firewall rules for kubernetes nodes"

  rule {
    comment = "Accept all from managers"
    log     = "warning"
    type    = "in"
    source  = "+" + proxmox_virtual_environment_firewall_ipset.managers.name
    action  = "ACCEPT"
  }

  rule {
    comment = "Accept anything from anywhere"
    log     = "warning"
    type    = "in"
    action  = "ACCEPT"
  }

  rule {
    comment = "Reject SSH from everyone"
    log     = "warning"
    type    = "in"
    dport   = "22"
    proto   = "tcp"
    action  = "REJECT"
  }
}

resource "proxmox_virtual_environment_cluster_firewall_security_group" "postgres" {
  name    = "postgres"
  comment = "Firewall rules for PostgreSQL servers"

  rule {
    comment = "Allow all from managers"
    log     = "warning"
    type    = "in"
    source  = "+" + proxmox_virtual_environment_firewall_ipset.managers.name
    action  = "ACCEPT"
  }

  rule {
    comment = "Allow Postgres clients"
    log     = "warning"
    type    = "in"
    dport   = "5432"
    proto   = "tcp"
    action  = "ACCEPT"
  }
}
