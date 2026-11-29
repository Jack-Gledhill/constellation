resource "proxmox_virtual_environment_firewall_ipset" "pelican" {
  name    = "pelican"
  comment = "Pelican Wings and all the Eggs running on them"

  cidr {
    name = local.subnet_cidr
  }
}

resource "proxmox_virtual_environment_cluster_firewall_security_group" "pelican" {
  name    = "pelican"
  comment = "Rules for traffic entering Pelican nodes"

  rule {
    comment = "Allow all from managers"
    log     = "warning"
    type    = "in"
    source  = "+" + var.managers_ipset
    action  = "ACCEPT"
  }

  rule {
    comment = "Allow SFTP between nodes"
    log     = "warning"
    type    = "in"
    dport   = "2022"
    proto   = "tcp"
    source  = "+" + proxmox_virtual_environment_firewall_ipset.pelican.name
    action  = "ACCEPT"
  }

  rule {
    comment = "Allow HTTP between nodes"
    log     = "warning"
    type    = "in"
    dport   = "8080"
    proto   = "tcp"
    source  = "+" + proxmox_virtual_environment_firewall_ipset.pelican.name
    action  = "ACCEPT"
  }

  rule {
    comment = "Allow TCP connections for sidecars"
    log     = "warning"
    type    = "in"
    dport   = "6600:6699"
    proto   = "tcp"
    action  = "ACCEPT"
  }

  rule {
    comment = "Allow Minecraft Bedrock"
    log     = "warning"
    type    = "in"
    dport   = "19132:19199"
    proto   = "tcp"
    action  = "ACCEPT"
  }

  rule {
    comment = "Allow Minecraft Java"
    log     = "warning"
    type    = "in"
    dport   = "25565:25599"
    proto   = "tcp"
    action  = "ACCEPT"
  }

  rule {
    comment = "Allow Minecraft Java Query"
    log     = "warning"
    type    = "in"
    dport   = "25565:25599"
    proto   = "udp"
    action  = "ACCEPT"
  }

  rule {
    comment = "Allow Terraria/Satisfactory"
    log     = "warning"
    type    = "in"
    dport   = "7777:7799"
    proto   = "tcp"
    action  = "ACCEPT"
  }

  rule {
    comment = "Allow Satisfactory"
    log     = "warning"
    type    = "in"
    dport   = "7777:7799"
    proto   = "udp"
    action  = "ACCEPT"
  }
}
