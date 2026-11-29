resource "proxmox_virtual_environment_firewall_ipset" "kubernetes" {
  name    = "kubernetes"
  comment = "Kubernetes nodes and virtual IPs"

  cidr {
    name = local.subnet_cidr
  }

  cidr {
    name = local.virtual_subnet_cidr
  }
}

resource "proxmox_virtual_environment_firewall_ipset" "kubernetes_nodes" {
  name    = "kubernetes-nodes"
  comment = "Kubernetes nodes only"

  cidr {
    name = local.subnet_cidr
  }
}

resource "proxmox_virtual_environment_firewall_ipset" "kubernetes_vips" {
  name    = "kubernetes-vips"
  comment = "Kubernetes virtual IPs only"

  cidr {
    name = local.virtual_subnet_cidr
  }
}

resource "proxmox_virtual_environment_cluster_firewall_security_group" "kubernetes" {
  name    = "kubernetes"
  comment = "Standard firewall rules for kubernetes nodes"

  rule {
    comment = "Accept all from managers"
    log     = "warning"
    type    = "in"
    source  = "+" + var.managers_ipset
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

