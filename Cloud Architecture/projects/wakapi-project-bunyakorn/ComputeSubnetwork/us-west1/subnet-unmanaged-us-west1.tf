resource "google_compute_subnetwork" "subnet_unmanaged_us_west1" {
  ip_cidr_range              = "10.10.1.0/24"
  name                       = "subnet-unmanaged-us-west1"
  network                    = "https://www.googleapis.com/compute/v1/projects/wakapi-project-bunyakorn/global/networks/vpc-unmanaged"
  private_ipv6_google_access = "DISABLE_GOOGLE_ACCESS"
  project                    = "wakapi-project-bunyakorn"
  purpose                    = "PRIVATE"
  region                     = "us-west1"
  stack_type                 = "IPV4_ONLY"
}
# terraform import google_compute_subnetwork.subnet_unmanaged_us_west1 projects/wakapi-project-bunyakorn/regions/us-west1/subnetworks/subnet-unmanaged-us-west1
