variable "region" {
  description = "DigitalOcean region slug for all resources."
  type        = string
  default     = "sfo2"
}

variable "recordings_bucket_name" {
  description = "Name of the Space holding the review council's recordings. Unique across all of DigitalOcean in the region."
  type        = string
  default     = "openlxx-recordings"
}
