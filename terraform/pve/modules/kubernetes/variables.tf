variable "machines" {
  type = list(object({
    id          = string
    hostname    = string
    description = string
    node        = string
    pcie_devices = list(object({
      device = string
      id     = string
    }))
    ip_address = string
    cores      = number
    ram        = number
  }))
  description = "List of configurations for K8s VMs"
}

variable "dns_domain" {
  type        = string
  description = "DNS search domain to use for local lookups"
}

variable "ssh_public_keys" {
  type        = list(string)
  description = "List of SSH public keys to use for the root user"
}

variable "image_id" {
  type        = string
  description = "ID of the Debian cloud image to use as the OS"
}

variable "managers_ipset" {
  type        = string
  description = "Name of the IPSet containing addresses of all manager devices"
}
