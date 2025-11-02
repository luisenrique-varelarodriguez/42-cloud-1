resource "google_compute_firewall" "this" {
  name    = var.name
  network = var.network

  allow {
    protocol = "tcp"
    ports    = var.ports
  }

  source_ranges = ["0.0.0.0/0"]
  target_tags   = var.target_tags
}
