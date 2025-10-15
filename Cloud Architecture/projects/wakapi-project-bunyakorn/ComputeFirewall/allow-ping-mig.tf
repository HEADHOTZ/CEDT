resource "google_compute_firewall" "allow_ping_mig" {
  allow {
    protocol = "icmp"
  }

  direction     = "INGRESS"
  name          = "allow-ping-mig"
  network       = "https://www.googleapis.com/compute/v1/projects/wakapi-project-bunyakorn/global/networks/vpc-mig"
  priority      = 1000
  project       = "wakapi-project-bunyakorn"
  source_ranges = ["0.0.0.0/0"]
}
# terraform import google_compute_firewall.allow_ping_mig projects/wakapi-project-bunyakorn/global/firewalls/allow-ping-mig
