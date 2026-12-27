# DNS records at Porkbun for openlxx.org and openseptuagint.org, which leads to it.
#
# Porkbun's own NS records are left out. So are the email forwarding rules, because this
# repository is public and their targets are private addresses.
#
# Enable "API Access" for each domain in Porkbun Domain Management before planning or applying.
locals {
  dns_records = {
    "openlxx.org/@/A" = {
      domain  = "openlxx.org"
      type    = "A"
      content = digitalocean_reserved_ip.site.ip_address
    }
    "openlxx.org/www/A" = {
      domain    = "openlxx.org"
      subdomain = "www"
      type      = "A"
      content   = digitalocean_reserved_ip.site.ip_address
    }
    "openlxx.org/@/MX/fwd1.porkbun.com" = {
      domain   = "openlxx.org"
      type     = "MX"
      content  = "fwd1.porkbun.com"
      priority = 10
    }
    "openlxx.org/@/MX/fwd2.porkbun.com" = {
      domain   = "openlxx.org"
      type     = "MX"
      content  = "fwd2.porkbun.com"
      priority = 20
    }
    "openlxx.org/@/TXT/spf" = {
      domain  = "openlxx.org"
      type    = "TXT"
      content = "v=spf1 include:_spf.porkbun.com ~all"
    }

    "openseptuagint.org/@/ALIAS" = {
      domain  = "openseptuagint.org"
      type    = "ALIAS"
      content = "openlxx.org"
    }
    "openseptuagint.org/www/ALIAS" = {
      domain    = "openseptuagint.org"
      subdomain = "www"
      type      = "ALIAS"
      content   = "www.openlxx.org"
    }
  }
}

resource "porkbun_dns_record" "this" {
  for_each = local.dns_records

  domain    = each.value.domain
  subdomain = try(each.value.subdomain, null)
  type      = each.value.type
  content   = each.value.content
  ttl       = 600
  priority  = try(each.value.priority, null)
}
