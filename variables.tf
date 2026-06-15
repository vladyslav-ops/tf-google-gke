variable "GOOGLE_REGION" {
  type        = string
  default     = "us-central1-c"
  description = "GCP region/zone to deploy the GKE cluster in"
}

variable "GOOGLE_PROJECT" {
  type        = string
  description = "GCP project ID (no default - must be set in vars.tfvars)"
}

variable "GKE_NUM_NODES" {
  type        = number
  default     = 2
  description = "Number of nodes in the GKE node pool"
}
