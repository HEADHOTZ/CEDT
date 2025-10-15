resource "google_compute_instance" "unmanaged_instance_1" {
  boot_disk {
    auto_delete = true
    device_name = "unmanaged-instance-1"

    initialize_params {
      image = "https://www.googleapis.com/compute/beta/projects/debian-cloud/global/images/debian-12-bookworm-v20250910"
      size  = 10
      type  = "pd-balanced"
    }

    mode   = "READ_WRITE"
    source = "https://www.googleapis.com/compute/v1/projects/wakapi-project-bunyakorn/zones/us-west1-a/disks/unmanaged-instance-1"
  }

  confidential_instance_config {
    enable_confidential_compute = false
  }

  labels = {
    goog-ops-agent-policy = "v2-x86-template-1-4-0"
    managed-by-cnrm       = "true"
  }

  machine_type = "e2-micro"

  metadata = {
    enable-osconfig = "TRUE"
    ssh-keys        = "g67015080:ecdsa-sha2-nistp256 AAAAE2VjZHNhLXNoYTItbmlzdHAyNTYAAAAIbmlzdHAyNTYAAABBBF850Az7L7vk6j0GlSH2Pu4smllfzavgkhGt97YsuBM+RRqJd9xFGSiKK1DDIFAZtOaVLKIhfh/G4BweCI0+LIE= google-ssh {\"userName\":\"67015080@kmitl.ac.th\",\"expireOn\":\"2025-10-14T06:41:50+0000\"}\ng67015080:ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAHOhMdSYWY9+l5/Y0CeRS3Gy2dsHtYT+xYOiBSqwq0X7suRaPGVvJziooZY4P8G3WwcZrN6fX+WL76qDWBi6ArsA9XFAvTBS5Mu2Xq+w+q99kp1Y99mHNxrCOwq6hmcoP+12ZBpZ0XS/aWfOGyL+IcJYka6m47tT2Fq3+Lcku36Eb/pDaYbQDt2pUXEg/QNYwykpvcErUetQ472lxNn6SsBQIjdQqYWc01Qbz2u7i/f6o71/qOui7CPwidlBzQp6ByVgUBbWevnfTZraGDxy56fPErD2K2/1AIdJyXr5XqDhisSOZzlrnHN2uS0TBDspN3PpFh4A6B+aidi0Hnn1OaE= google-ssh {\"userName\":\"67015080@kmitl.ac.th\",\"expireOn\":\"2025-10-14T06:41:54+0000\"}\ng67015080:ecdsa-sha2-nistp256 AAAAE2VjZHNhLXNoYTItbmlzdHAyNTYAAAAIbmlzdHAyNTYAAABBBCHB+rQ+56m2S2X47GUSsdOJrRs2FcygsB4REvOtLnrQY9wNkfnhqgJ01kihp/6foN0VA0y+O3OfiECOCsbw82I= google-ssh {\"userName\":\"67015080@kmitl.ac.th\",\"expireOn\":\"2025-10-14T06:43:19+0000\"}\ng67015080:ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAGV/ADN991VGtJQ8jjbO+XgolnYsRLDwxUXU/skNX4CBrzP5WAU5jINUTyzDjPGfAf9V+Xfwo4yiC4/iRrN4guscIqCmORQWn56qFZX7UPW8vOp92E0JqpHjBl5/5Gm6vEsF9xAa0tAe8b7yp31EHHJp9JYPG+Umkd9lgM4PnvzI7VT2JMGwTpvvgP18jFAcTalSVUnH1KNZgpZriLVkimajxAKNz4vXTMqgDBg7BuhYv0/hh+DfV9GO9bJEUo1CMWtuTZJd2WjsxV5k3c7vgYn7BqBic8p9TAHIFYtiElJ6SpfnSScDJe3aItZdfisUcWKnrm92dtaW2TG94ejj7V8= google-ssh {\"userName\":\"67015080@kmitl.ac.th\",\"expireOn\":\"2025-10-14T06:43:24+0000\"}"
  }

  name = "unmanaged-instance-1"

  network_interface {
    access_config {
      network_tier = "PREMIUM"
    }

    network            = "https://www.googleapis.com/compute/v1/projects/wakapi-project-bunyakorn/global/networks/vpc-unmanaged"
    network_ip         = "10.10.1.5"
    stack_type         = "IPV4_ONLY"
    subnetwork         = "https://www.googleapis.com/compute/v1/projects/wakapi-project-bunyakorn/regions/us-west1/subnetworks/subnet-unmanaged-us-west1"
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

  tags = ["http-server", "https-server"]
  zone = "us-west1-a"
}
# terraform import google_compute_instance.unmanaged_instance_1 projects/wakapi-project-bunyakorn/zones/us-west1-a/instances/unmanaged-instance-1
