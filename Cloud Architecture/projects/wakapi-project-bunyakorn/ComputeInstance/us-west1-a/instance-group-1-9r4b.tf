resource "google_compute_instance" "instance_group_1_9r4b" {
  boot_disk {
    auto_delete = true
    device_name = "wakapi-template"

    initialize_params {
      image = "https://www.googleapis.com/compute/beta/projects/debian-cloud/global/images/debian-12-bookworm-v20250910"
      size  = 10
      type  = "pd-balanced"
    }

    mode   = "READ_WRITE"
    source = "https://www.googleapis.com/compute/v1/projects/wakapi-project-bunyakorn/zones/us-west1-a/disks/instance-group-1-9r4b"
  }

  confidential_instance_config {
    enable_confidential_compute = false
  }

  labels = {
    managed-by-cnrm = "true"
  }

  machine_type = "e2-small"

  metadata = {
    created-by         = "projects/567995654951/zones/us-west1-a/instanceGroupManagers/instance-group-1"
    instance-template  = "projects/567995654951/regions/us-west1/instanceTemplates/wakapi-template-small"
    startup-script-url = "gs://start-script-bucket/startscript.sh"
  }

  name = "instance-group-1-9r4b"

  network_interface {
    access_config {
      nat_ip       = "136.117.54.1"
      network_tier = "PREMIUM"
    }

    network            = "https://www.googleapis.com/compute/v1/projects/wakapi-project-bunyakorn/global/networks/vpc-mig"
    network_ip         = "10.10.2.20"
    stack_type         = "IPV4_ONLY"
    subnetwork         = "https://www.googleapis.com/compute/v1/projects/wakapi-project-bunyakorn/regions/us-west1/subnetworks/subnet-mig-us-west1"
    subnetwork_project = "wakapi-project-bunyakorn"
  }

  project = "wakapi-project-bunyakorn"

  reservation_affinity {
    type = "ANY_RESERVATION"
  }

  scheduling {
    automatic_restart   = true
    on_host_maintenance = "MIGRATE"
    provisioning_model  = "STANDARD"
  }

  service_account {
    email  = "567995654951-compute@developer.gserviceaccount.com"
    scopes = ["https://www.googleapis.com/auth/devstorage.read_only", "https://www.googleapis.com/auth/logging.write", "https://www.googleapis.com/auth/monitoring.write", "https://www.googleapis.com/auth/service.management.readonly", "https://www.googleapis.com/auth/servicecontrol", "https://www.googleapis.com/auth/trace.append"]
  }

  shielded_instance_config {
    enable_integrity_monitoring = true
    enable_vtpm                 = true
  }

  tags = ["mig-instance"]
  zone = "us-west1-a"
}
# terraform import google_compute_instance.instance_group_1_9r4b projects/wakapi-project-bunyakorn/zones/us-west1-a/instances/instance-group-1-9r4b
