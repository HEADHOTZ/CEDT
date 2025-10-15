resource "google_compute_instance_group" "instance_group_1" {
  description = "This instance group is controlled by Instance Group Manager 'instance-group-1'. To modify instances in this group, use the Instance Group Manager API: https://cloud.google.com/compute/docs/reference/latest/instanceGroupManagers"
  instances   = ["https://www.googleapis.com/compute/beta/projects/wakapi-project-bunyakorn/zones/us-west1-a/instances/instance-group-1-9r4b"]
  name        = "instance-group-1"

  named_port {
    name = "http"
    port = 80
  }

  network = "https://www.googleapis.com/compute/beta/projects/wakapi-project-bunyakorn/global/networks/vpc-mig"
  project = "wakapi-project-bunyakorn"
  zone    = "us-west1-a"
}
# terraform import google_compute_instance_group.instance_group_1 projects/wakapi-project-bunyakorn/zones/us-west1-a/instanceGroups/instance-group-1
