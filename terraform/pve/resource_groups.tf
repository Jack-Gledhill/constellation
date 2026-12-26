resource "proxmox_virtual_environment_pool" "kubernetes" {
  pool_id = "kubernetes"
  comment = "Control plane and worker nodes in the Kubernetes cluster"
}

resource "proxmox_virtual_environment_pool" "postgres" {
  pool_id = "postgres"
  comment = "PostgreSQL database servers"
}
