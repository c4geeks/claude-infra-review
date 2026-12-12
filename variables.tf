variable "project_id" {
  type = string
}

variable "region" {
  type    = string
  default = "europe-west1"
}

variable "labels" {
  type = map(string)
  default = {
    environment = "staging"
    managed_by  = "opentofu"
    team        = "platform"
  }
}
