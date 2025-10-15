resource "google_compute_route" "peering_route_bdf53534bd6a3351" {
  description = "Auto generated route via peering [peering-mig-to-unmanaged]."
  dest_range  = "10.10.1.0/24"
  name        = "peering-route-bdf53534bd6a3351"
  network     = "https://www.googleapis.com/compute/v1/projects/wakapi-project-bunyakorn/global/networks/vpc-mig"
  priority    = 0
  project     = "wakapi-project-bunyakorn"
}
# terraform import google_compute_route.peering_route_bdf53534bd6a3351 projects/wakapi-project-bunyakorn/global/routes/peering-route-bdf53534bd6a3351
