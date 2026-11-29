locals {
  pbs_server      = "scorpio.starsystem.dev"
  pbs_fingerprint = "4f:9a:9d:d2:8b:cd:74:20"
  pbs_datastore   = "sagittarius"
  pbs_username    = "sagittarius@pbs"
}

resource "proxmox_storage_pbs" "scorpio" {
  id = "pbs"

  server      = local.pbs_server
  fingerprint = local.pbs_fingerprint
  username    = local.pbs_username
  password    = var.pbs_password

  content                 = ["backup"]
  datastore               = local.pbs_datastore
  generate_encryption_key = true

  backups {
    keep_all = true
  }
}

resource "proxmox_backup_job" "daily_backup" {
  id       = "daily-backup"
  comment  = "Backup all LXCs and VMs at midnight"
  schedule = "*-*-* 00:00"
  storage  = proxmox_storage_pbs.scorpio.id

  all                       = true
  repeat_missed             = true
  mode                      = "suspend"
  compress                  = "zstd"
  notification_mode         = "notification-system"
  notes_template            = "{{vmid}} ({{guestname}})"
  pbs_change_detection_mode = "metadata"

  fleecing = {
    enabled = true
    storage = proxmox_storage_directory.local.id
  }

  prune_backups = {
    keep-daily   = "7"
    keep-weekly  = "4"
    keep-monthly = "12"
  }
}
