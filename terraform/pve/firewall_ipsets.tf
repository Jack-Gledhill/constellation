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

resource "proxmox_virtual_environment_firewall_ipset" "postgres" {
  name    = "postgres"
  comment = "All PostgreSQL servers"

  cidr {
    name = "10.30.2.0/24"
  }
}

resource "proxmox_virtual_environment_firewall_ipset" "kubernetes" {
  name    = "kubernetes"
  comment = "Kubernetes nodes and virtual IPs"

  cidr {
    name = "10.30.0.0/24"
  }

  cidr {
    name = "10.30.1.0/24"
  }
}

resource "proxmox_virtual_environment_firewall_ipset" "kubernetes_nodes" {
  name    = "kubernetes-nodes"
  comment = "Kubernetes nodes only"

  cidr {
    name = "10.30.0.0/24"
  }
}

resource "proxmox_virtual_environment_firewall_ipset" "kubernetes_vips" {
  name    = "kubernetes-vips"
  comment = "Kubernetes virtual IPs only"

  cidr {
    name = "10.30.1.0/24"
  }
}
