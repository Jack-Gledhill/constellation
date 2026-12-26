terraform {
  required_version = ">= 1.11.0"

  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "0.118.0"
    }
  }
}

provider "proxmox" {
  endpoint  = var.pve_endpoint
  api_token = var.pve_api_token
}

data "proxmox_virtual_environment_nodes" "all" {}

data "http" "ssh_keys" {
  url = "https://jackgledhill.com/ssh.keys"
}

locals {
  domain          = "starsystem.dev"
  authorized_keys = split("\n", data.http.ssh_keys.response_body)
}

# TODO: notifications
# TODO: file stores
