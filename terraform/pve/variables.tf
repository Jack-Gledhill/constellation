variable "pve_endpoint" {
  type        = string
  description = "Endpoint to use when connecting to PVE API. Should include a port number, but not a protocol"
}

variable "pve_api_token" {
  type        = string
  description = "Proxmox VE API token including the username and realm"
  sensitive   = true
}

variable "pbs_password" {
  type        = string
  description = "Password to use when authenticating to Proxmox Backup Server"
  sensitive   = true
}

variable "cloudflare_account_id" {
  type        = string
  description = "Cloudflare API account ID used for ACME DNS challenges"
}

variable "cloudflare_token" {
  type        = string
  description = "Cloudflare API token used for ACME DNS challenges"
  sensitive   = true
}
