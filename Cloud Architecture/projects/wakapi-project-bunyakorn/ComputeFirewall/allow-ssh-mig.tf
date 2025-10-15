resource "google_compute_firewall" "allow_ssh_mig" {
  allow {
    ports    = ["22"]
    protocol = "tcp"
  }

  direction     = "INGRESS"
  name          = "allow-ssh-mig"
  network       = "https://www.googleapis.com/compute/v1/projects/wakapi-project-bunyakorn/global/networks/vpc-mig"
  priority      = 1000
  project       = "wakapi-project-bunyakorn"
  source_ranges = ["0.0.0.0/0"]
}
# terraform import google_compute_firewall.allow_ssh_mig projects/wakapi-project-bunyakorn/global/firewalls/allow-ssh-mig
