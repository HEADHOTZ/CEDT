resource "google_compute_firewall" "vpc_unmanaged_allow_http" {
  allow {
    ports    = ["80"]
    protocol = "tcp"
  }

  direction     = "INGRESS"
  name          = "vpc-unmanaged-allow-http"
  network       = "https://www.googleapis.com/compute/v1/projects/wakapi-project-bunyakorn/global/networks/vpc-unmanaged"
  priority      = 1000
  project       = "wakapi-project-bunyakorn"
  source_ranges = ["0.0.0.0/0"]
  target_tags   = ["http-server"]
}
# terraform import google_compute_firewall.vpc_unmanaged_allow_http projects/wakapi-project-bunyakorn/global/firewalls/vpc-unmanaged-allow-http
