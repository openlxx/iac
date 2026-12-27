resource "digitalocean_project" "this" {
  name        = "OpenLXX"
  purpose     = "Web Application"
  environment = "Production"
}

# Only what Terraform creates. The Droplet, its Reserved IP and the database were already in the
# project, and this resource can't be imported.
resource "digitalocean_project_resources" "this" {
  project   = digitalocean_project.this.id
  resources = [digitalocean_spaces_bucket.recordings.urn]
}

# The account's default VPC for the region, which DigitalOcean owns and won't delete, so it is
# looked up rather than managed.
data "digitalocean_vpc" "default" {
  region = var.region
}
