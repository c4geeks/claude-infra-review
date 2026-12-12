terraform {
  backend "gcs" {
    bucket = "your-gcp-project-id-tofu-state"
    prefix = "staging"
  }
}
