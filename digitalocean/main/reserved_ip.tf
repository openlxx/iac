# The address openlxx.org's DNS records point at.
resource "digitalocean_reserved_ip" "site" {
  region = var.region

  lifecycle {
    prevent_destroy = true

    # Set by digitalocean_reserved_ip_assignment.
    ignore_changes = [droplet_id]
  }
}

resource "digitalocean_reserved_ip_assignment" "site" {
  ip_address = digitalocean_reserved_ip.site.ip_address
  droplet_id = digitalocean_droplet.site.id
}
