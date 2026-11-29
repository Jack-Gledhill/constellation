variable "containers" {
  type = list(object({
    id           = string
    hostname     = string
    description  = string
    node         = string
    datastore_id = string
    ip_address   = string
  }))
  description = "List of configurations for Postgres containers"
}

variable "dns_domain" {
  type        = string
  description = "DNS search domain to use for local lookups"
}

variable "ssh_public_keys" {
  type        = list(string)
  description = "List of SSH public keys to use for the root user"
}

variable "template_id" {
  type        = string
  description = "ID of the CT template file to use for this container"
}

variable "managers_ipset" {
  type        = string
  description = "Name of the IPSet containing addresses of all manager devices"
}
