resource "proxmox_virtual_environment_firewall_ipset" "postgres" {
  name    = "postgres"
  comment = "All PostgreSQL servers"

  cidr {
    name = local.subnet_cidr
  }
}

resource "proxmox_virtual_environment_cluster_firewall_security_group" "postgres" {
  name    = "postgres"
  comment = "Firewall rules for PostgreSQL servers"

  rule {
    comment = "Allow all from managers"
    log     = "warning"
    type    = "in"
    source  = "+" + var.managers_ipset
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
