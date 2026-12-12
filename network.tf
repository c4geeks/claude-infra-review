resource "google_compute_network" "staging" {
  name                    = "staging-vpc"
  auto_create_subnetworks = false
}

resource "google_compute_subnetwork" "app" {
  name                     = "staging-app"
  ip_cidr_range            = "10.20.0.0/24"
  region                   = var.region
  network                  = google_compute_network.staging.id
  private_ip_google_access = true
}
