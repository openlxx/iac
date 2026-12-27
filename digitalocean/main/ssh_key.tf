resource "digitalocean_ssh_key" "operator" {
  name       = "openlxx"
  public_key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIEiBuYNVug2GeRoirCJSZH6+aIAcTIKtQcb/99Kc7hMH admin@openlxx.org"
}
