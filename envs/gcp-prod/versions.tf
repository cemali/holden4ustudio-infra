terraform {
  required_version = ">= 1.16.0"

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 8.0"
    }
    helm = {
      source  = "hashicorp/helm"
      version = "~> 3.2"
    }
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 3.6"
    }
  }

  # Remote state in a private, versioned GCS bucket (created once with gcloud).
  # GCS backends lock the state automatically during plan/apply.
  backend "gcs" {
    bucket = "holden4ustudio-pos-482113-tfstate"
    prefix = "gcp-prod"
  }
}
