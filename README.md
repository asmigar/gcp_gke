# GKE Infrastructure Deployment with OpenToFu and Terragrunt

This repository contains OpenToFu configuration managed by Terragrunt to deploy a Google Kubernetes Engine (GKE) cluster on Google Cloud Platform (GCP).

## Prerequisites

Before running this code, ensure you have the following installed and configured:

1.  **OpenToFu**: [Install OpenToFu](https://opentofu.org/docs/intro/install/)
2.  **Terragrunt**: [Install Terragrunt](https://github.com/ntr/terragrunt)
3.  **Google Cloud SDK (gcloud)**: [Install Google Cloud SDK](https://cloud.google.com/sdk/docs/install)
4.  **GCP Project**: A project with the following APIs enabled:
    *   Compute Engine API
    *   Kubernetes Engine API
    *   IAM & Admin API

## Setup

1.  **Authenticate with Google Cloud**:
    Run the following command to authorize OpenToFu to access your GCP resources:
    ```bash
    gcloud auth application-default login
    ```

2.  **Configure Variables**:
    Edit the `terragrunt.hcl` file to include your specific project details:
    *   `project_id`: Your Google Cloud Project ID.
    *   `region`: The region where you want to deploy (e.g., `us-central1`).
    *   `cluster_name`: The name of the GKE cluster.
    *   `node_count`: The initial number of nodes.
    *   `service_account_email`: The email of the service account for the GKE nodes.

## Deployment Steps

Follow these steps to deploy the infrastructure using Terragrunt:

### 1. Initialize Terragrunt
Initialize the working directory and download the necessary providers:
```bash
terragrunt init
```

### 2. Review the Execution Plan
See what Terragrunt will create, update, or destroy:
```bash
terragrunt plan
```

### 3. Apply the Configuration
Deploy the resources to your GCP project:
```bash
terragrunt apply
```
*You will be prompted to confirm the changes. Type `yes` to proceed.*

## Cleanup

To remove all resources managed by this configuration, run:
```bash
terragrunt destroy
```

## Configuration Overview
- **Network**: Creates a custom VPC and a dedicated subnetwork for the GKE cluster.
- **Cluster**: Deploys a standard GKE cluster with managed node pools enabled.
- **Node Pool**: Configures a production-ready node pool using `e2-medium` machines.
