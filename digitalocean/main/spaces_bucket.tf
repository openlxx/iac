# Recordings of the Greek made by review council members (openlxx/openlxx.org#470).
#
# Private: a recording is public only once an admin approves it, so the site's server reads the
# Space with its own key and decides what to serve.
#
# No Spaces key is managed here, because its secret would land in Terraform state. An operator
# makes the server's key by hand, limited to this bucket (see README.md).
resource "digitalocean_spaces_bucket" "recordings" {
  name   = var.recordings_bucket_name
  region = var.region
  acl    = "private"

  versioning {
    enabled = true
  }

  # A deleted or replaced recording can be recovered for 30 days, then it is really gone: a
  # member who deletes their voice should not have it kept forever.
  lifecycle_rule {
    id                                     = "expire-old-versions"
    enabled                                = true
    abort_incomplete_multipart_upload_days = 7

    noncurrent_version_expiration {
      days = 30
    }
  }

  # Recordings cannot be made again without their speaker.
  lifecycle {
    prevent_destroy = true
  }
}
