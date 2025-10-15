resource "google_compute_firewall" "allow_http_mig" {
  allow {
    ports    = ["80"]
    protocol = "tcp"
  }

  direction     = "INGRESS"
  name          = "allow-http-mig"
  network       = "https://www.googleapis.com/compute/v1/projects/wakapi-project-bunyakorn/global/networks/vpc-mig"
  priority      = 1000
  project       = "wakapi-project-bunyakorn"
  source_ranges = ["0.0.0.0/0"]
}
# terraform import google_compute_firewall.allow_http_mig projects/wakapi-project-bunyakorn/global/firewalls/allow-http-mig
