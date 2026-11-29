module "pelican" {
  source = "./modules/pelican"

  dns_domain      = local.domain
  managers_ipset  = proxmox_virtual_environment_firewall_ipset.managers.name
  image_id        = proxmox_download_file.debian_vm_image.id
  ssh_public_keys = local.ssh_public_keys
  wings           = []
}
