resource "google_compute_firewall" "db_access" {
  name    = "staging-db-access"
  network = google_compute_network.staging.name

  allow {
    protocol = "tcp"
    ports    = ["22", "5432"]
  }

  source_ranges = ["0.0.0.0/0"]
  target_tags   = ["postgres"]
}

resource "google_compute_instance" "postgres" {
  name         = "staging-postgres-01"
  machine_type = "e2-standard-4"
  zone         = "${var.region}-b"
  tags         = ["postgres"]

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-13"
      size  = 100
      type  = "pd-ssd"
    }
  }

  network_interface {
    subnetwork = google_compute_subnetwork.app.id
    access_config {}
  }

  metadata_startup_script = "apt-get update && apt-get install -y postgresql"
}
