resource "google_compute_health_check" "wakapi_health_check" {
  check_interval_sec = 5
  healthy_threshold  = 2

  http_health_check {
    port         = 80
    proxy_header = "NONE"
    request_path = "/"
  }

  name                = "wakapi-health-check"
  project             = "wakapi-project-bunyakorn"
  timeout_sec         = 5
  unhealthy_threshold = 2
}
# terraform import google_compute_health_check.wakapi_health_check projects/wakapi-project-bunyakorn/global/healthChecks/wakapi-health-check
