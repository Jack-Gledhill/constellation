output "pbs_encryption_key" {
  description = "Generated encryption key used to encrypt backups"
  value       = proxmox_storage_pbs.scorpio.generated_encryption_key
  sensitive   = true
}

output "pbs_encryption_key_fingerprint" {
  description = "Fingerprint of the encryption key currently in use"
  value       = proxmox_storage_pbs.scorpio.encryption_key_fingerprint
}
