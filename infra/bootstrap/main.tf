terraform {
  required_version = ">= 1.5.0"
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 6.0"
    }
  }
}

provider "google" {
  project = var.project_id
  region  = var.region
}

variable "project_id" {
  type    = string
  default = "cnp-gke"
}

variable "region" {
  type    = string
  default = "australia-southeast1"
}

# Bucket names are unique across all of Google Cloud.
# If apply says the name is taken, add something personal, e.g. cnp-gke-tfstate-prajakta01
variable "bucket_name" {
  type    = string
  default = "cnp-gke-tfstate"
}

resource "google_storage_bucket" "tfstate" {
  name                        = var.bucket_name
  location                    = var.region
  storage_class               = "STANDARD"
  uniform_bucket_level_access = true
  public_access_prevention    = "enforced"

  # lets terraform destroy remove the bucket at the end of the project
  force_destroy = true

  versioning {
    enabled = true
  }
}

output "bucket_name" {
  value = google_storage_bucket.tfstate.name
}

output "project_id" {
  value = var.project_id
}