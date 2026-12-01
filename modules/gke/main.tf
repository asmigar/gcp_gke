provider "google" {
  project = var.project_id
  region  = var.region
}

# --- Network Infrastructure ---
resource "google_compute_network" "default" {
  name                    = "${var.cluster_name}-network"
  project                 = var.project_id
  description             = "Network for GKE cluster"
  auto_create_subnetworks = false
}

resource "google_compute_subnetwork" "default" {
  name          = "${var.cluster_name}-subnet"
  ip_cidr_range = "10.0.0.0/16"
  network        = google_compute_network.default.name
  region         = var.region
  project        = var.project_id
}

resource "google_service_account" "default" {
  account_id   = "service-account-id"
  display_name = "Service Account"
}

# --- GKE Cluster ---
resource "google_container_cluster" "primary" {
  name               = var.cluster_name
  location           = var.region
  project            = var.project_id
  
  # We're not creating a default node pool here because we want to manage
  # it separately via the google_container_node_pool resource.
  deletion_protection = false
  
  network    = google_compute_network.default.name
  subnetwork = google_compute_subnetwork.default.name
}

# --- GKE Node Pool ---
resource "google_container_node_pool" "primary_nodes" {
  name       = "default-pool"
  cluster    = google_container_cluster.primary.id
  node_count = var.node_count
  
  node_config {
    preemptible  = true
    machine_type = "e2-medium"
    disk_size_gb = 20
    service_account = google_service_account.default.email
    oauth_scopes = [
       "https://www.googleapis.com/auth/cloud-platform"
    ]
  }
}

data "google_client_config" "default" {}

provider "kubernetes" {
  host                   = "https://${google_container_cluster.primary.endpoint}"
  token                  = data.google_client_config.default.access_token
  cluster_ca_certificate = base64decode(google_container_cluster.primary.master_auth[0].cluster_ca_certificate)
}