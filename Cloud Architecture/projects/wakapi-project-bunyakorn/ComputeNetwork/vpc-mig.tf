resource "google_compute_network" "vpc_mig" {
  auto_create_subnetworks                   = false
  mtu                                       = 1460
  name                                      = "vpc-mig"
  network_firewall_policy_enforcement_order = "AFTER_CLASSIC_FIREWALL"
  project                                   = "wakapi-project-bunyakorn"
  routing_mode                              = "REGIONAL"
}
# terraform import google_compute_network.vpc_mig projects/wakapi-project-bunyakorn/global/networks/vpc-mig
