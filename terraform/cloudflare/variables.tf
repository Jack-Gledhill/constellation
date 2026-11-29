variable "cloudflare_api_token" {
  type        = string
  description = "API token to use when authenticating with the Cloudflare API"
  sensitive   = true
}

variable "cloudflare_zone_id" {
  type        = string
  description = "ID of the Cloudflare zone to manage"
}
