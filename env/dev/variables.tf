variable "project_id" {
  description = "GCP project ID where the landing zone resources will be created"
  type        = string
}

variable "region" {
  description = "Primary region for resources"
  type        = string
  default     = "europe-west1"
}

variable "network_name" {
  description = "Name of the hub VPC"
  type        = string
  default     = "my-lz-hub-vpc"
}
