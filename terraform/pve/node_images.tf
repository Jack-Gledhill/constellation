locals {
  ct_template_name = "debian-13-standard_13.1.2_amd64.tar.zst"
}

resource "proxmox_download_file" "debian_vm_image" {
  for_each = data.proxmox_virtual_environment_nodes.all.names

  content_type = "iso"
  datastore_id = proxmox_storage_directory.local.id
  node_name    = each.value
  url          = "https://cloud.debian.org/images/cloud/trixie/latest/debian-13-generic-amd64.qcow2"
  file_name    = "debian-13-generic-amd64.img"
}

data "proxmox_file" "debian_ct_template" {
  for_each = data.proxmox_virtual_environment_nodes.all.names

  content_type = "vztmpl"
  datastore_id = proxmox_storage_directory.local.id
  node_name    = each.value
  file_name    = local.ct_template_name
}
