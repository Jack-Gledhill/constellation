output "kubernetes_csi_plugin_token" {
  description = "API token for proxmox-csi-plugin"
  value       = module.kubernetes.csi_plugin_token
  sensitive   = true
}

output "kubernetes_user_password" {
  description = "Password generated for the Kubernetes service account"
  value       = module.kubernetes.user_password
  sensitive   = true
}

output "pbs_encryption_key" {
  description = "Generated encryption key used to encrypt backups"
  value       = proxmox_storage_pbs.scorpio.generated_encryption_key
  sensitive   = true
}

output "pbs_encryption_key_fingerprint" {
  description = "Fingerprint of the encryption key currently in use"
  value       = proxmox_storage_pbs.scorpio.encryption_key_fingerprint
}
