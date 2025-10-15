resource "google_compute_route" "peering_route_2ad2581ee5332c00" {
  description = "Auto generated route via peering [peering-unmanaged-to-mig]."
  dest_range  = "10.10.2.0/24"
  name        = "peering-route-2ad2581ee5332c00"
  network     = "https://www.googleapis.com/compute/v1/projects/wakapi-project-bunyakorn/global/networks/vpc-unmanaged"
  priority    = 0
  project     = "wakapi-project-bunyakorn"
}
# terraform import google_compute_route.peering_route_2ad2581ee5332c00 projects/wakapi-project-bunyakorn/global/routes/peering-route-2ad2581ee5332c00
