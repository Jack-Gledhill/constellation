resource "proxmox_virtual_environment_vm" "machine" {
  name        = var.hostname
  description = var.description
  tags        = var.tags

  node_name       = var.node
  vm_id           = var.id
  pool_id         = var.pool_id
  keyboard_layout = "en-gb"

  migrate          = true # Migrates the VM when node_name changes instead of deleting and recreating
  protection       = true
  tablet_device    = false
  purge_on_destroy = false

  agent {
    enabled = true
  }

  cpu {
    cores = var.cores
    type  = "x86-64-v2-AES"
  }

  memory {
    dedicated = var.ram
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

  dynamic "disk" {
    for_each = var.disks
    content {
      datastore_id = disk.value.datastore_id
      interface    = disk.value.interface
      size         = disk.value.size
      file_format  = "qcow2"
      cache        = "none"
      aio          = "io_uring"
      discard      = "on"
      ssd          = disk.value.ssd
      backup       = disk.value.backup
      iothread     = true
      replicate    = false
    }
  }

  dynamic "hostpci" {
    for_each = var.pcie_devices
    content {
      device = hostpci.value.device
      id     = hostpci.value.id
      pcie   = true
    }
  }

  initialization {
    datastore_id = "local"
    upgrade      = true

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

resource "proxmox_virtual_environment_firewall_options" "machine_config" {
  depends_on = [proxmox_virtual_environment_vm.machine]

  node_name = var.node
  vm_id     = var.id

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

resource "proxmox_virtual_environment_firewall_rules" "machine_rules" {
  depends_on = [proxmox_virtual_environment_vm.machine]
  vm_id      = var.id

  dynamic "rule" {
    for_each = var.security_groups
    content {
      security_group = rule.value
      iface          = "net0"
    }
  }
}
