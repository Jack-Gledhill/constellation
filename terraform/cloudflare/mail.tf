locals {
  dmarc_policy = "\"v=DMARC1; p=none; sp=none; adkim=s; aspf=s; rua=mailto:967e2287af544ec2ae64da3a8bbf1d9a@dmarc-reports.cloudflare.net\""
  spf_policy   = "\"v=spf1 include:_spf.mx.cloudflare.net include:_spf.purelymail.com ~all\""
  dkim_policy  = "\"v=DKIM1; p=\""
  dkim_cnames = [
    {
      name    = "purelymail1._domainkey"
      content = "key1.dkimroot.purelymail.com"
    },
    {
      name    = "purelymail2._domainkey"
      content = "key2.dkimroot.purelymail.com"
    },
    {
      name    = "purelymail3._domainkey"
      content = "key3.dkimroot.purelymail.com"
    }
  ]
}

resource "cloudflare_dns_record" "dmarc_policy" {
  zone_id = var.cloudflare_zone_id
  name    = "_dmarc"
  type    = "TXT"
  comment = "[MANAGED BY TERRAFORM] DMARC policy"
  content = local.dmarc_policy
  ttl     = 1
}

resource "cloudflare_dns_record" "spf_policy" {
  zone_id = var.cloudflare_zone_id
  name    = "@"
  type    = "TXT"
  comment = "[MANAGED BY TERRAFORM] SPF policy"
  content = local.spf_policy
  ttl     = 1
}

resource "cloudflare_dns_record" "dkim_default_policy" {
  zone_id = var.cloudflare_zone_id
  name    = "*._domainkey"
  type    = "TXT"
  comment = "[MANAGED BY TERRAFORM] Default DKIM policy"
  content = local.dkim_policy
  ttl     = 1
}

resource "cloudflare_dns_record" "dkim_policies" {
  for_each = local.dkim_cnames

  zone_id = var.cloudflare_zone_id
  name    = each.value.name
  type    = "CNAME"
  comment = "[MANAGED BY TERRAFORM] Purelymail DKIM policy"
  content = each.value.content
  proxied = false
  ttl     = 1
}
