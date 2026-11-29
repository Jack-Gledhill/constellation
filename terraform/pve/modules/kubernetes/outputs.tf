output "csi_plugin_token" {
  description = "API token for proxmox-csi-plugin"
  value       = proxmox_user_token.csi_plugin.value
  sensitive   = true
}

output "user_password" {
  description = "Password generated for the Kubernetes service account"
  value       = random_password.user.result
  sensitive   = true
}
