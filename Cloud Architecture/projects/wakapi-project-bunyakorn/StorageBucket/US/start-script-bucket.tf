resource "google_storage_bucket" "start_script_bucket" {
  force_destroy = false

  labels = {
    managed-by-cnrm = "true"
  }

  location                 = "US"
  name                     = "start-script-bucket"
  project                  = "wakapi-project-bunyakorn"
  public_access_prevention = "enforced"

  soft_delete_policy {
    retention_duration_seconds = 604800
  }

  storage_class               = "STANDARD"
  uniform_bucket_level_access = true
}
# terraform import google_storage_bucket.start_script_bucket start-script-bucket
