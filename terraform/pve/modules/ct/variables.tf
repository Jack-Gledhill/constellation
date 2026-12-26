variable "id" {
  type        = number
  description = "ID of the new container"
}

variable "hostname" {
  type        = string
  description = "DNS hostname of this container"
}

variable "description" {
  type        = string
  default     = ""
  description = "Description of the container, which will show in the Notes menu"
}

variable "pool_id" {
  type        = string
  default     = ""
  description = "Name of the resource pool this container should be part of"
}

variable "tags" {
  type        = list(string)
  default     = []
  description = "List of tags to add to the container"
}

variable "node" {
  type        = string
  description = "Name of the node to run this container on"
}

variable "cores" {
  type        = number
  default     = 2
  description = "Number of virtual CPU cores to give this container"
}

variable "ram" {
  type        = number
  default     = 1024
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
  type = list(object({
    path         = string
    datastore_id = string
    size         = optional(number, 8)
    backup       = optional(bool, true)
  }))
  default     = []
  description = "List of sub-volumes to mount into the container"
}

variable "authorized_keys" {
  type        = list(string)
  default     = []
  description = "List of SSH public keys to use for the root user"
}

variable "security_groups" {
  type        = list(string)
  default     = []
  description = "List of security groups to use for this container's firewall"
}
