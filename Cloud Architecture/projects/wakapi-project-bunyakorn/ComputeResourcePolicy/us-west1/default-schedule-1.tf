resource "google_compute_resource_policy" "default_schedule_1" {
  name    = "default-schedule-1"
  project = "wakapi-project-bunyakorn"
  region  = "us-west1"

  snapshot_schedule_policy {
    retention_policy {
      max_retention_days    = 14
      on_source_disk_delete = "KEEP_AUTO_SNAPSHOTS"
    }

    schedule {
      daily_schedule {
        days_in_cycle = 1
        start_time    = "05:00"
      }
    }
  }
}
# terraform import google_compute_resource_policy.default_schedule_1 projects/wakapi-project-bunyakorn/regions/us-west1/resourcePolicies/default-schedule-1
