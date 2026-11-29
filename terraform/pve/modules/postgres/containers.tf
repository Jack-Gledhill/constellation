resource "proxmox_virtual_environment_container" "postgres" {
  for_each = var.containers

  vm_id       = each.value.id
  pool_id     = proxmox_virtual_environment_pool.postgres.id
  description = each.value.description
  tags        = ["postgres"]

  node_name        = each.value.node
  unprivileged     = true
  started          = true
  protection       = true
  start_on_boot    = true
  purge_on_destroy = false
  migrate          = true # LXC will be migrated if node name is changed instead of recreated

  cpu {
    cores = 2
  }

  memory {
    dedicated = 1024
  }

  disk {
    datastore_id = "local"
    size         = 2
    replicate    = false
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
    hostname = each.value.hostname

    dns {
      domain  = var.dns_domain
      servers = [local.subnet_gateway]
    }

    ip_config {
      ipv4 {
        address = each.value.ip_address
        gateway = local.subnet_gateway
      }
    }

    user_account {
      keys = var.ssh_public_keys
    }
  }
}

resource "proxmox_virtual_environment_firewall_options" "container_config" {
  for_each   = var.containers
  depends_on = [proxmox_virtual_environment_container.postgres]

  node_name    = each.value.node
  container_id = each.value.id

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
  for_each   = var.containers
  depends_on = [proxmox_virtual_environment_container.postgres]

  container_id = each.value.id

  rule {
    security_group = proxmox_virtual_environment_cluster_firewall_security_group.postgres.id
    iface          = "net0"
  }
}
