output "recordings_bucket_name" {
  description = "Name of the Space holding the council's recordings."
  value       = digitalocean_spaces_bucket.recordings.name
}

output "recordings_endpoint" {
  description = "S3 endpoint for the recordings Space."
  value       = "https://${digitalocean_spaces_bucket.recordings.region}.digitaloceanspaces.com"
}
