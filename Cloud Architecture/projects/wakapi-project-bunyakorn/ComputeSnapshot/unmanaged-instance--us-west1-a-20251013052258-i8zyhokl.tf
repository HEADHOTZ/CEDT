resource "google_compute_snapshot" "unmanaged_instance__us_west1_a_20251013052258_i8zyhokl" {
  labels = {
    managed-by-cnrm = "true"
  }

  name              = "unmanaged-instance--us-west1-a-20251013052258-i8zyhokl"
  project           = "wakapi-project-bunyakorn"
  source_disk       = "https://www.googleapis.com/compute/v1/projects/wakapi-project-bunyakorn/zones/us-west1-a/disks/unmanaged-instance-1"
  storage_locations = ["us"]
}
# terraform import google_compute_snapshot.unmanaged_instance__us_west1_a_20251013052258_i8zyhokl projects/wakapi-project-bunyakorn/global/snapshots/unmanaged-instance--us-west1-a-20251013052258-i8zyhokl
