module "kube1" {
  source = "./modules/vm"

  id         = 100
  hostname   = "kube1"
  pool_id    = proxmox_virtual_environment_pool.kubernetes.id
  tags       = ["kubernetes"]
  node       = "sagittarius"
  cores      = 16
  ram        = 32768
  image_id   = proxmox_download_file.debian_vm_image.id
  dns_domain = local.domain
  gateway    = "10.30.0.1"
  ip_address = "10.30.0.2"
  pcie_devices = [{
    id     = "hostpci0"
    device = "0000:0a:00.0"
  }]
  authorized_keys = local.authorized_keys
  security_groups = [proxmox_virtual_environment_cluster_firewall_security_group.kubernetes.id]
}
