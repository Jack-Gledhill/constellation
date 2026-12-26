variable "id" {
  type        = number
  description = "ID of the new VM"
}

variable "hostname" {
  type        = string
  description = "DNS hostname of this VM"
}

variable "description" {
  type        = string
  default     = ""
  description = "Description of the VM, which will show in the Notes menu"
}

variable "pool_id" {
  type        = string
  default     = ""
  description = "Name of the resource pool this VM should be part of"
}

variable "tags" {
  type        = list(string)
  default     = []
  description = "List of tags to add to the VM"
}

variable "node" {
  type        = string
  description = "Name of the node to run this VM on"
}

variable "cores" {
  type        = number
  default     = 2
  description = "Number of virtual CPU cores to give this VM"
}

variable "ram" {
  type        = number
  default     = 2048
  description = "Amount of RAM to allocate to this VM in MB"
}

variable "image_id" {
  type        = string
  description = "ID of the OS image file for this VM to run"
}

variable "dns_domain" {
  type        = string
  description = "DNS search domain for this VM's network"
}

variable "gateway" {
  type        = string
  description = "IPv4 address of the VM's gateway"
}

variable "ip_address" {
  type        = string
  description = "Static IPv4 address to assign to this VM"
}

variable "pcie_devices" {
  type = list(object({
    device = string
    id     = string
  }))
  default     = []
  description = "List of host PCIe devices to attach to this VM"
}

variable "disks" {
  type = list(object({
    datastore_id = string
    interface    = string
    size         = optional(number, 64)
    ssd          = optional(bool, false)
    backup       = optional(bool, true)
  }))
  default     = []
  description = "List of virtual disks to mount into the container"
}

variable "authorized_keys" {
  type        = list(string)
  default     = []
  description = "List of SSH public keys to use for the root user"
}

variable "security_groups" {
  type        = list(string)
  default     = []
  description = "List of security groups to use for this VM's firewall"
}
