resource "proxmox_apt_standard_repository" "no_subscription" {
  for_each = data.proxmox_virtual_environment_nodes.all.names

  node   = each.value
  handle = "no-subscription"
}

resource "proxmox_apt_repository" "no_subscription" {
  for_each = data.proxmox_virtual_environment_nodes.all.names

  enabled   = true
  node      = each.value
  file_path = proxmox_apt_standard_repository.no_subscription.file_path
  index     = proxmox_apt_standard_repository.no_subscription.index
}

resource "proxmox_apt_standard_repository" "enterprise" {
  for_each = data.proxmox_virtual_environment_nodes.all.names

  node   = each.value
  handle = "enterprise"
}

resource "proxmox_apt_repository" "enterprise" {
  for_each = data.proxmox_virtual_environment_nodes.all.names

  enabled   = true
  node      = each.value
  file_path = proxmox_apt_standard_repository.enterprise.file_path
  index     = proxmox_apt_standard_repository.enterprise.index
}

resource "proxmox_apt_standard_repository" "test" {
  for_each = data.proxmox_virtual_environment_nodes.all.names

  node   = each.value
  handle = "test"
}

resource "proxmox_apt_repository" "test" {
  for_each = data.proxmox_virtual_environment_nodes.all.names

  enabled   = true
  node      = each.value
  file_path = proxmox_apt_standard_repository.test.file_path
  index     = proxmox_apt_standard_repository.test.index
}

resource "proxmox_apt_standard_repository" "ceph_squid_no_subscription" {
  for_each = data.proxmox_virtual_environment_nodes.all.names

  node   = each.value
  handle = "ceph-squid-no-subscription"
}

resource "proxmox_apt_repository" "ceph_squid_no_subscription" {
  for_each = data.proxmox_virtual_environment_nodes.all.names

  enabled   = true
  node      = each.value
  file_path = proxmox_apt_standard_repository.ceph_squid_no_subscription.file_path
  index     = proxmox_apt_standard_repository.ceph_squid_no_subscription.index
}

resource "proxmox_apt_standard_repository" "ceph_squid_enterprise" {
  for_each = data.proxmox_virtual_environment_nodes.all.names

  node   = each.value
  handle = "ceph-squid-enterprise"
}

resource "proxmox_apt_repository" "ceph_squid_enterprise" {
  for_each = data.proxmox_virtual_environment_nodes.all.names

  enabled   = true
  node      = each.value
  file_path = proxmox_apt_standard_repository.ceph_squid_enterprise.file_path
  index     = proxmox_apt_standard_repository.ceph_squid_enterprise.index
}

resource "proxmox_apt_standard_repository" "ceph_squid_test" {
  for_each = data.proxmox_virtual_environment_nodes.all.names

  node   = each.value
  handle = "ceph-squid-test"
}

resource "proxmox_apt_repository" "ceph_squid_test" {
  for_each = data.proxmox_virtual_environment_nodes.all.names

  enabled   = true
  node      = each.value
  file_path = proxmox_apt_standard_repository.ceph_squid_test.file_path
  index     = proxmox_apt_standard_repository.ceph_squid_test.index
}

resource "proxmox_apt_standard_repository" "ceph_tentacle_no_subscription" {
  for_each = data.proxmox_virtual_environment_nodes.all.names

  node   = each.value
  handle = "ceph-tentacle-no-subscription"
}

resource "proxmox_apt_repository" "ceph_tentacle_no_subscription" {
  for_each = data.proxmox_virtual_environment_nodes.all.names

  enabled   = true
  node      = each.value
  file_path = proxmox_apt_standard_repository.ceph_tentacle_no_subscription.file_path
  index     = proxmox_apt_standard_repository.ceph_tentacle_no_subscription.index
}

resource "proxmox_apt_standard_repository" "ceph_tentacle_enterprise" {
  for_each = data.proxmox_virtual_environment_nodes.all.names

  node   = each.value
  handle = "ceph-tentacle-enterprise"
}

resource "proxmox_apt_repository" "ceph_tentacle_enterprise" {
  for_each = data.proxmox_virtual_environment_nodes.all.names

  enabled   = true
  node      = each.value
  file_path = proxmox_apt_standard_repository.ceph_tentacle_enterprise.file_path
  index     = proxmox_apt_standard_repository.ceph_tentacle_enterprise.index
}

resource "proxmox_apt_standard_repository" "ceph_tentacle_test" {
  for_each = data.proxmox_virtual_environment_nodes.all.names

  node   = each.value
  handle = "ceph-tentacle-test"
}

resource "proxmox_apt_repository" "ceph_tentacle_test" {
  for_each = data.proxmox_virtual_environment_nodes.all.names

  enabled   = true
  node      = each.value
  file_path = proxmox_apt_standard_repository.ceph_tentacle_test.file_path
  index     = proxmox_apt_standard_repository.ceph_tentacle_test.index
}
