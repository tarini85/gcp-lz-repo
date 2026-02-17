provider "google" {
  project = var.project_id
  region  = var.region
  # We rely on ADC (GOOGLE_APPLICATION_CREDENTIALS or gcloud auth application-default login)
}

module "network" {
  source       = "../../modules/network"
  project_id   = var.project_id
  network_name = var.network_name
  region       = var.region

  # small example subnets: adjust or extend as needed
  subnets = [
    {
      name          = "tt-hub-subnet-a"
      ip_cidr_range = "10.10.0.0/20"
      region        = var.region
    },
    {
      name          = "tt-hub-subnet-b"
      ip_cidr_range = "10.11.0.0/20"
      region        = var.region
    }
  ]
}
