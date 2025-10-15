resource "google_compute_snapshot" "unmanaged_instance__us_west1_a_20251012052258_v6fv28y5" {
  labels = {
    managed-by-cnrm = "true"
  }

  name              = "unmanaged-instance--us-west1-a-20251012052258-v6fv28y5"
  project           = "wakapi-project-bunyakorn"
  source_disk       = "https://www.googleapis.com/compute/v1/projects/wakapi-project-bunyakorn/zones/us-west1-a/disks/unmanaged-instance-1"
  storage_locations = ["us"]
}
# terraform import google_compute_snapshot.unmanaged_instance__us_west1_a_20251012052258_v6fv28y5 projects/wakapi-project-bunyakorn/global/snapshots/unmanaged-instance--us-west1-a-20251012052258-v6fv28y5
