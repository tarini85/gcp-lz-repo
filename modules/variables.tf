# Duplicate of variables declared in main.tf (Terraform best practice)
variable "project_id" {
  type = string
}

variable "network_name" {
  type    = string
  default = "my-lz-hub-vpc"
}

variable "region" {
  type    = string
  default = "europe-west1"
}

variable "subnets" {
  type = list(object({
    name          = string
    ip_cidr_range = string
    region        = string
  }))
}
