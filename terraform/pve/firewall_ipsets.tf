resource "proxmox_virtual_environment_firewall_ipset" "lan" {
  name    = "lan"
  comment = "Matches all addresses in Constellation's network"

  cidr {
    name = "10.0.0.0/8"
  }
}

resource "proxmox_virtual_environment_firewall_ipset" "pve" {
  name    = "pve"
  comment = "Address range for PVE nodes and KVMs"

  cidr {
    name = "10.10.0.0/24"
  }

  cidr {
    name = "10.10.1.0/24"
  }
}

resource "proxmox_virtual_environment_firewall_ipset" "managers" {
  name    = "managers"
  comment = "Addresses of devices with management access"

  cidr {
    name = "10.20.0.0/24"
  }

  cidr {
    name = "10.20.1.0/24"
  }
}

resource "proxmox_virtual_environment_firewall_ipset" "guests" {
  name    = "guests"
  comment = "All PVE guests lie within this IPSet"

  cidr {
    name = "10.30.0.0/16"
  }
}
