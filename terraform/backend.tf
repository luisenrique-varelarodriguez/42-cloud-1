# Terraform Backend Configuration
# 
# This configures a remote backend using Google Cloud Storage (GCS) to store
# the Terraform state file. This provides:
# - State locking to prevent concurrent modifications
# - State versioning for rollback capabilities
# - Shared state for team collaboration
#
# Prerequisites:
# 1. Create a GCS bucket: gsutil mb -p inception-474507 -l us-central1 gs://inception-474507-terraform-state
# 2. Enable versioning: gsutil versioning set on gs://inception-474507-terraform-state
# 3. Run: terraform init -migrate-state (to migrate existing local state)

terraform {
  backend "gcs" {
    bucket = "inception-474507-terraform-state"
    prefix = "cloud-1/state"
  }
}
