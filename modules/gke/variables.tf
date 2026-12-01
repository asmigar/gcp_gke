variable "project_id" {
  description = "The GCP Project ID"
  type        = string
}

variable "region" {
  description = "The GCP Region"
  type        = string
}

variable "cluster_name" {
  description = "The name of the GKE cluster"
  type        = string
}

variable "node_count" {
  description = "The initial number of nodes"
  type        = number
}

variable "service_account_email" {
  description = "The email of the service account used by GKE nodes"
  type        = string
}
