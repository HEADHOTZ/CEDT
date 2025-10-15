resource "google_compute_firewall" "vpc_unmanaged_allow_https" {
  allow {
    ports    = ["443"]
    protocol = "tcp"
  }

  direction     = "INGRESS"
  name          = "vpc-unmanaged-allow-https"
  network       = "https://www.googleapis.com/compute/v1/projects/wakapi-project-bunyakorn/global/networks/vpc-unmanaged"
  priority      = 1000
  project       = "wakapi-project-bunyakorn"
  source_ranges = ["0.0.0.0/0"]
  target_tags   = ["https-server"]
}
# terraform import google_compute_firewall.vpc_unmanaged_allow_https projects/wakapi-project-bunyakorn/global/firewalls/vpc-unmanaged-allow-https
