# Terragrunt configuration for the GKE cluster

# Define the remote state
remote_state {
  generate = {
    path      = "backend.tf"
    if_exists = "overwrite"
  }
  backend = "gcs"
  config = {
    bucket   = "gcp_gke"
    prefix   = path_relative_to_include()
    project  = "primeval-jet-515106-d4"
    location = "us-central1"
  }
}

terraform {
  source = "./modules/gke"
}

inputs = {
  project_id            = "primeval-jet-515106-d4"
  region                = "us-central1"
  cluster_name          = "main-cluster"
  node_count            = 1
  service_account_email = "PROJECT_NUMBER-compute.svc.google.com@development.iam.gserviceaccount.com"
}
