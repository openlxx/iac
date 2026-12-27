# The server behind openlxx.org. It was made by hand and set up with etc/bootstrap.sh in
# openlxx/openlxx.org, which still owns everything on it.
resource "digitalocean_droplet" "site" {
  name       = "openlxx.org-0"
  region     = var.region
  size       = "s-1vcpu-2gb"
  image      = "ubuntu-24-04-x64"
  vpc_uuid   = data.digitalocean_vpc.default.id
  monitoring = true

  lifecycle {
    prevent_destroy = true

    # Read only when a Droplet is made, and a change to either would replace the live one.
    ignore_changes = [image, ssh_keys]
  }
}
