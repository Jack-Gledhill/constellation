resource "proxmox_acme_certificate" "nodes" {
  for_each = data.proxmox_virtual_environment_nodes.all.names

  node_name = each.value
  account   = proxmox_acme_account.letsencrypt.name

  domains = [
    {
      domain = each.value + "." + local.domain
      plugin = proxmox_acme_dns_plugin.cloudflare.plugin
    }
  ]
}
