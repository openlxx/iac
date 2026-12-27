# Authentication comes from environment variables (loaded from .env by the Makefile):
#   DIGITALOCEAN_TOKEN
#   SPACES_ACCESS_KEY_ID
#   SPACES_SECRET_ACCESS_KEY
#   PORKBUN_API_KEY
#   PORKBUN_SECRET_KEY
#
# The Spaces keys do two jobs: digitalocean_spaces_bucket calls DigitalOcean's S3 API with them,
# and they authenticate the remote state backend in the private openlxx-tfstate Space (the
# Makefile maps SPACES_* to AWS_*).
provider "digitalocean" {}

provider "porkbun" {}
