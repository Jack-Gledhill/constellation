module "postgres-sso" {
  source                = "./modules/ct"

  id = 200
  hostname = "postgres-sso"
  tags = ["postgresql"]
  pool_id = proxmox_virtual_environment_pool.postgres.id
  node = "sagittarius"
  template_id     = data.proxmox_file.debian_ct_template.id
  dns_domain      = local.domain
  gateway = "10.30.0.1"
  ip_address = "10.30.2.1"
  mount_points = [{
    path = "/var/lib/postgresql"
    datastore_id = proxmox_storage_zfspool.zfs.id
    size = 2
  }]
  ssh_public_keys = local.ssh_public_keys
  security_groups = [proxmox_virtual_environment_cluster_firewall_security_group.postgres.id]
}
