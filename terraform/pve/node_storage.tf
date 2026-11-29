locals {
  zfs_pools = [{
    node = "sagittarius"
    pool = "pool"
  }]
}

resource "proxmox_storage_directory" "local" {
  id    = "local"
  nodes = data.proxmox_virtual_environment_nodes.all.names

  path          = "/var/lib/vz"
  content       = ["images", "import", "iso", "rootdir", "snippets", "vztmpl"]
  preallocation = "metadata"
}

resource "proxmox_storage_zfspool" "zfs" {
  for_each = local.zfs_pools

  id    = each.value.pool
  nodes = [each.value.node]

  zfs_pool       = each.value.pool
  content        = ["images", "rootdir"]
  blocksize      = "16k"
  thin_provision = true
}
