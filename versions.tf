terraform {
    required_version = "~> 1.14.0"
    required_providers {
      mygoogle = {
        source = "hashicorp/google"
        version = "~> 6.0"
      }
    }
    backend "gcs" {
  }
}

provider "mygoogle" {
    project = var.ws_project
    region = var.ws_region1
    zone = var.ws_availability_zone
}