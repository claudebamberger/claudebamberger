### Terraform (tool) https://developer.hashicorp.com/terraform/install
# V1.7.2 -...-> 1.11.3 (2025-04)
# ->V1.14 (2026-04)
terraform {
  # version tf
  required_version = ">=1.11, <2.0"
  required_providers {
    google = {
      # https://registry.terraform.io/providers/hashicorp/google/latest
      # https://search.opentofu.org/provider/opentofu/google/latest/
      source  = "opentofu/google"
      # 5.14 -> 6.28 (2025-04)
      # 6.28 -> 7.28 (2026-04)
      # version = ">=6.28, <7.0"
      # version = ">=7.28, <8.0"
      version = ">=8.12, <9.0"
    }
    # aussi module vpc dans main.tf module vpc
    # source = "terraform-google-modules/network/google"
    # version = "~> 9.0" -> 9.3 (2025-04, even 10.0 exists)
    # version = "9.3" -> "~>18.0" (2026-04)
  }
}
provider "google" {
  project = var.GCP_PROJECT_ID
  region  = var.GCP_REGION
  //zone    = ""
}