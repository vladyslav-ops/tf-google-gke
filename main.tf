# Root configuration: provisions a GKE cluster by consuming the reusable
# tf-google-gke-cluster module published on GitHub.
module "gke_cluster" {
  source         = "github.com/vladyslav-ops/tf-google-gke-cluster"
  GOOGLE_REGION  = var.GOOGLE_REGION
  GOOGLE_PROJECT = var.GOOGLE_PROJECT
  GKE_NUM_NODES  = var.GKE_NUM_NODES
}

# ---------------------------------------------------------------------------
# Remote state backend (Google Cloud Storage).
#
# Enable this AFTER you have created the GCS bucket (see README). The bucket
# must already exist before `terraform init` can configure the backend, so it
# is kept commented out to allow local-state init/validate/plan beforehand.
#
# terraform {
#   backend "gcs" {
#     bucket = "your-bucket-name"
#     prefix = "terraform/state"
#   }
# }
# ---------------------------------------------------------------------------
