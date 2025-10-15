resource "google_compute_instance_group" "unmanaged_group" {
  instances = ["https://www.googleapis.com/compute/beta/projects/wakapi-project-bunyakorn/zones/us-west1-a/instances/unmanaged-instance-1"]
  name      = "unmanaged-group"

  named_port {
    name = "http"
    port = 80
  }

  network = "https://www.googleapis.com/compute/beta/projects/wakapi-project-bunyakorn/global/networks/vpc-unmanaged"
  project = "wakapi-project-bunyakorn"
  zone    = "us-west1-a"
}
# terraform import google_compute_instance_group.unmanaged_group projects/wakapi-project-bunyakorn/zones/us-west1-a/instanceGroups/unmanaged-group
