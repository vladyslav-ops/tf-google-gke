# GKE cluster infrastructure (Terraform root module)

This repository provisions a Google Kubernetes Engine (GKE) cluster by consuming
the reusable [`tf-google-gke-cluster`](https://github.com/vladyslav-ops/tf-google-gke-cluster)
module.

## Layout

| File                 | Purpose                                                        |
|----------------------|----------------------------------------------------------------|
| `main.tf`            | Calls the `gke_cluster` module; holds the (commented) GCS backend |
| `variables.tf`       | Input variables: `GOOGLE_PROJECT`, `GOOGLE_REGION`, `GKE_NUM_NODES` |
| `vars.tfvars`        | Real values — **gitignored**, never committed                  |
| `vars.tfvars.example`| Template to copy into `vars.tfvars`                            |

## Prerequisites

- Terraform >= 1.0
- `gcloud` authenticated against a GCP project with the GKE & Compute APIs enabled
- [Infracost](https://www.infracost.io/docs/) (for cost estimation)

## Usage

```bash
# 1. Provide your values
cp vars.tfvars.example vars.tfvars   # then edit it

# 2. Initialise (downloads the module + providers)
terraform init

# 3. Format & validate
terraform fmt
terraform validate

# 4. Preview changes (requires GCP credentials)
terraform plan -var-file=vars.tfvars

# 5. Estimate cost
infracost breakdown --path . --terraform-var-file vars.tfvars

# 6. Apply / inspect / tear down
terraform apply -var-file=vars.tfvars
terraform show
terraform destroy -var-file=vars.tfvars
```

## Remote state on Google Cloud Storage

State is stored locally by default. To move it to a GCS bucket:

1. Create the bucket (one-time):

   ```bash
   gsutil mb -l US gs://<your-bucket-name>
   gsutil versioning set on gs://<your-bucket-name>
   ```

2. Uncomment the `backend "gcs"` block in `main.tf` and set `bucket`.

3. Re-initialise so Terraform migrates state to the bucket:

   ```bash
   terraform init
   ```

### State security notes

- Terraform state can contain **sensitive data** (tokens, certificates, the
  cluster access token from this module's outputs). Treat the bucket as secret.
- Restrict access with IAM (`roles/storage.objectAdmin` only for the people /
  service accounts that run Terraform) and keep object **versioning** on.
- Never commit state files or `vars.tfvars` — both are covered by `.gitignore`.
- Provide credentials to Terraform via environment (e.g. `GOOGLE_APPLICATION_CREDENTIALS`,
  `TF_VAR_*`) or a secret manager — not by hardcoding them in the repo.
