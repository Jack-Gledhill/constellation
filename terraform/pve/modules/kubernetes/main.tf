terraform {
  required_version = ">= 1.11.0"

  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "0.118.0"
    }
  }
}

locals {
  subnet_cidr    = "10.30.0.0/24"
  subnet_gateway = "10.30.0.1"

  virtual_subnet_cidr = "10.30.1.0/24"
}
