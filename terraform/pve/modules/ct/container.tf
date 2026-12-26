resource "proxmox_virtual_environment_container" "container" {
  vm_id       = var.id
  description = var.description
  pool_id     = var.pool_id
  tags        = var.tags

  node_name        = var.node
  unprivileged     = true
  started          = true
  protection       = true
  start_on_boot    = true
  purge_on_destroy = false
  migrate          = true # LXC will be migrated if node name is changed instead of recreated

  cpu {
    cores = var.cores
  }

  memory {
    dedicated = var.ram
  }

  disk {
    datastore_id = "local"
    size         = 2
    replicate    = false
  }

  dynamic "mount_point" {
    for_each = var.mount_points
    content {
      path      = mount_point.value.path
      volume    = mount_point.value.datastore_id
      size      = mount_point.value.size
      backup    = mount_point.value.backup
      replicate = false
      shared    = false
    }
  }

  mount_point {
    path      = "/var/lib/postgresql"
    volume    = each.value.datastore_id
    size      = 8
    backup    = true
    replicate = false
    shared    = false
  }

  network_interface {
    bridge   = "vmbr0"
    name     = "eth0"
    enabled  = true
    firewall = true
  }

  operating_system {
    template_file_id = var.template_id
    type             = "debian"
  }

  initialization {
    hostname = var.hostname

    dns {
      domain  = var.dns_domain
      servers = [var.gateway]
    }

    ip_config {
      ipv4 {
        address = var.ip_address
        gateway = var.gateway
      }
    }

    user_account {
      keys = var.ssh_public_keys
    }
  }
}

resource "proxmox_virtual_environment_firewall_options" "container_config" {
  depends_on = [proxmox_virtual_environment_container.container]

  node_name    = var.node
  container_id = var.id

  enabled       = true
  input_policy  = "REJECT"
  log_level_in  = "warning"
  output_policy = "ACCEPT"
  log_level_out = "warning"
  dhcp          = true
  ipfilter      = true
  macfilter     = true

  # IPv6 options
  ndp  = false
  radv = false
}

resource "proxmox_virtual_environment_firewall_rules" "container_rules" {
  depends_on   = [proxmox_virtual_environment_container.container]
  container_id = var.id

  dynamic "rule" {
    for_each = var.security_groups
    content {
      security_group = rule.value
      iface          = "net0"
    }
  }
}
