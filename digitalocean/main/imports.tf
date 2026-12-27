# Adopts the resources that were made by hand. This file can be deleted once applied.
import {
  to = digitalocean_project.this
  id = "d1d64ad7-cf42-4991-8c1f-f8c4864a6c75"
}

import {
  to = digitalocean_ssh_key.operator
  id = "61259580"
}

import {
  to = digitalocean_droplet.site
  id = "624792213"
}

import {
  to = digitalocean_reserved_ip.site
  id = "138.197.233.101"
}

import {
  to = digitalocean_reserved_ip_assignment.site
  id = "138.197.233.101,624792213"
}

import {
  to = digitalocean_database_cluster.council
  id = "23676ded-896a-4fb4-b7c4-13aff468f0bd"
}

# Previously managed by jamesaorson/iac.
import {
  for_each = {
    "openlxx.org/@/A"                   = "607576431_openlxx.org_A"
    "openlxx.org/www/A"                 = "607580182_openlxx.org_A"
    "openlxx.org/@/MX/fwd1.porkbun.com" = "607576488_openlxx.org_MX"
    "openlxx.org/@/MX/fwd2.porkbun.com" = "607576492_openlxx.org_MX"
    "openlxx.org/@/TXT/spf"             = "607576495_openlxx.org_TXT"
    "openseptuagint.org/@/ALIAS"        = "607576455_openseptuagint.org_ALIAS"
    "openseptuagint.org/www/ALIAS"      = "607580242_openseptuagint.org_ALIAS"
  }
  to = porkbun_dns_record.this[each.key]
  id = each.value
}
