# The review council's database. Its schema is migrated by the site's deploy, not here.
#
# The cluster's admin password is in the Terraform state, as the provider exports it. The state
# Space is private; never make it, or a planfile, public.
resource "digitalocean_database_cluster" "council" {
  name                 = "openlxx-postgres"
  engine               = "pg"
  version              = "18"
  size                 = "db-s-1vcpu-1gb"
  region               = var.region
  node_count           = 1
  storage_size_mib     = 10240
  private_network_uuid = data.digitalocean_vpc.default.id
  project_id           = digitalocean_project.this.id

  lifecycle {
    prevent_destroy = true
  }
}

# Only the site's server may connect.
resource "digitalocean_database_firewall" "council" {
  cluster_id = digitalocean_database_cluster.council.id

  rule {
    type  = "droplet"
    value = digitalocean_droplet.site.id
  }
}
