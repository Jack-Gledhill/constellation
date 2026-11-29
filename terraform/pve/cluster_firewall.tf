resource "proxmox_virtual_environment_cluster_firewall" "config" {
  # Keep global firewall off until node management rules have been configured
  depends_on = [proxmox_node_firewall.all]

  enabled  = true
  ebtables = true

  input_policy   = "REJECT"
  output_policy  = "ACCEPT"
  forward_policy = "ACCEPT"

  log_ratelimit {
    enabled = true
    burst   = 5
    rate    = "1/second"
  }
}
