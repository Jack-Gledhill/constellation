variable "id" {
  type        = number
  description = "ID of the new container"
}

variable "hostname" {
  type        = string
  description = "DNS hostname of this container"
}

variable "description" {
  type        = optional(string)
  description = "Description of the container, which will show in the Notes menu"
}

variable "pool_id" {
  type        = optional(string)
  description = "Name of the resource pool this container should be part of"
}

variable "tags" {
  type        = optional(list(string), [])
  description = "List of tags to add to the container"
}

variable "node" {
  type        = string
  description = "Name of the node to run this container on"
}

variable "cores" {
  type        = optional(number, 2)
  description = "Number of virtual CPU cores to give this container"
}

variable "ram" {
  type        = optional(number, 1024)
  description = "Amount of RAM to allocate to this container in MB"
}

variable "template_id" {
  type        = string
  description = "ID of the container template file for this container to run"
}

variable "dns_domain" {
  type        = string
  description = "DNS search domain for this container's network"
}

variable "gateway" {
  type        = string
  description = "IPv4 address of the container's gateway"
}

variable "ip_address" {
  type        = string
  description = "Static IPv4 address to assign to this container"
}

variable "mount_points" {
  type = optional(list(object({
    path         = string
    datastore_id = string
    size         = optional(number, 8)
    backup       = optional(bool, true)
  })), [])
  description = "List of sub-volumes to mount into the container"
}

variable "ssh_public_keys" {
  type        = optional(list(string), [])
  description = "List of SSH public keys to use for the root user"
}

variable "security_groups" {
  type        = optional(list(string), [])
  description = "List of security groups to use for this container's firewall"
}
