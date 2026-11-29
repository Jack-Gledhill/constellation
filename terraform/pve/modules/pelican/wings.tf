resource "proxmox_virtual_environment_vm" "wings" {
  for_each = var.wings

  name        = each.value.hostname
  description = each.value.description
  tags        = ["pelican"]

  node_name       = each.value.node
  vm_id           = each.value.id
  pool_id         = proxmox_virtual_environment_pool.pelican.id
  keyboard_layout = "en-gb"

  migrate          = true # Migrates the VM when node_name changes instead of deleting and recreating
  protection       = true
  tablet_device    = false
  purge_on_destroy = false

  agent {
    enabled = true
  }

  cpu {
    cores = each.value.cores
    type  = "x86-64-v2-AES"
  }

  memory {
    dedicated = each.value.ram
  }

  disk {
    datastore_id = "local"
    file_id      = var.image_id
    interface    = "scsi0"
    file_format  = "qcow2"
    cache        = "none"
    aio          = "io_uring"
    discard      = "on"
    size         = 16
    ssd          = true
    iothread     = true
    backup       = true
    replicate    = false
  }

  initialization {
    datastore_id = "local"
    upgrade      = true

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
      username = "root"
      keys     = var.ssh_public_keys
    }
  }

  network_device {
    bridge   = "vmbr0"
    firewall = true
  }

  operating_system {
    type = "other"
  }
}

resource "proxmox_virtual_environment_firewall_options" "wings_config" {
  for_each   = var.wings
  depends_on = [proxmox_virtual_environment_vm.wings]

  node_name = each.value.node
  vm_id     = each.value.id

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

resource "proxmox_virtual_environment_firewall_rules" "wings_rules" {
  for_each   = var.wings
  depends_on = [proxmox_virtual_environment_vm.wings]

  vm_id = each.value.id

  rule {
    security_group = proxmox_virtual_environment_cluster_firewall_security_group.pelican.id
    iface          = "net0"
  }
}
