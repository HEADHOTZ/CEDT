resource "google_compute_subnetwork" "subnet_mig_us_west1" {
  ip_cidr_range              = "10.10.2.0/24"
  name                       = "subnet-mig-us-west1"
  network                    = "https://www.googleapis.com/compute/v1/projects/wakapi-project-bunyakorn/global/networks/vpc-mig"
  private_ipv6_google_access = "DISABLE_GOOGLE_ACCESS"
  project                    = "wakapi-project-bunyakorn"
  purpose                    = "PRIVATE"
  region                     = "us-west1"
  stack_type                 = "IPV4_ONLY"
}
# terraform import google_compute_subnetwork.subnet_mig_us_west1 projects/wakapi-project-bunyakorn/regions/us-west1/subnetworks/subnet-mig-us-west1
