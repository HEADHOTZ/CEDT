resource "google_compute_firewall" "allow_ping_unmanaged" {
  allow {
    protocol = "icmp"
  }

  direction     = "INGRESS"
  name          = "allow-ping-unmanaged"
  network       = "https://www.googleapis.com/compute/v1/projects/wakapi-project-bunyakorn/global/networks/vpc-unmanaged"
  priority      = 1000
  project       = "wakapi-project-bunyakorn"
  source_ranges = ["0.0.0.0/0"]
}
# terraform import google_compute_firewall.allow_ping_unmanaged projects/wakapi-project-bunyakorn/global/firewalls/allow-ping-unmanaged
