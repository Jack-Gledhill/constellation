locals {
  public_ip   = "193.28.39.4"
  scorpio_ip  = "176.126.78.213"
  gh_pages_ip = "185.199.108.153"
}

resource "cloudflare_dns_record" "root" {
  zone_id = var.cloudflare_zone_id
  name    = "@"
  type    = "A"
  content = local.gh_pages_ip
  proxied = false
  ttl     = 1
}

resource "cloudflare_dns_record" "services" {
  zone_id = var.cloudflare_zone_id
  name    = "*"
  type    = "A"
  content = local.public_ip
  proxied = false
  ttl     = 1
}

resource "cloudflare_dns_record" "scorpio" {
  zone_id = var.cloudflare_zone_id
  name    = "scorpio"
  type    = "A"
  content = local.scorpio_ip
  proxied = false
  ttl     = 1
}
