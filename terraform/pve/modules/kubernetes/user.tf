resource "random_password" "user" {
  length  = 32
  special = true
}

resource "proxmox_virtual_environment_user" "kubernetes" {
  user_id  = "kubernetes"
  password = random_password.user.result
  comment  = "Service account for the Kubernetes cluster"
}
