resource "google_storage_bucket" "backups" {
  name                        = "${var.project_id}-staging-backups"
  location                    = "EU"
  uniform_bucket_level_access = true
  public_access_prevention    = "inherited"
  force_destroy               = true
  labels                      = var.labels

  versioning {
    enabled = true
  }
}
