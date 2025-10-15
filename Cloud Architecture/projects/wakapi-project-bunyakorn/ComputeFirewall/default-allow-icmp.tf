resource "google_compute_firewall" "default_allow_icmp" {
  allow {
    protocol = "icmp"
  }

  description   = "Allow ICMP from anywhere"
  direction     = "INGRESS"
  name          = "default-allow-icmp"
  network       = "https://www.googleapis.com/compute/v1/projects/wakapi-project-bunyakorn/global/networks/default"
  priority      = 65534
  project       = "wakapi-project-bunyakorn"
  source_ranges = ["0.0.0.0/0"]
}
# terraform import google_compute_firewall.default_allow_icmp projects/wakapi-project-bunyakorn/global/firewalls/default-allow-icmp
