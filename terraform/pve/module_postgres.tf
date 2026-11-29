module "postgres" {
  source = "./modules/postgres"

  dns_domain      = local.domain
  managers_ipset  = proxmox_virtual_environment_firewall_ipset.managers.name
  template_id     = data.proxmox_file.debian_ct_template.id
  ssh_public_keys = local.ssh_public_keys
  containers      = []
}
