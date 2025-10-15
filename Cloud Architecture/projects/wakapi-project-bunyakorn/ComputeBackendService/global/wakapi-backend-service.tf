resource "google_compute_backend_service" "wakapi_backend_service" {
  connection_draining_timeout_sec = 300
  health_checks                   = ["https://www.googleapis.com/compute/v1/projects/wakapi-project-bunyakorn/global/healthChecks/wakapi-health-check"]
  load_balancing_scheme           = "EXTERNAL"

  log_config {
    sample_rate = 0
  }

  name             = "wakapi-backend-service"
  port_name        = "http"
  project          = "wakapi-project-bunyakorn"
  protocol         = "HTTP"
  security_policy  = "https://www.googleapis.com/compute/beta/projects/wakapi-project-bunyakorn/global/securityPolicies/default-security-policy-for-wakapi-backend-service"
  session_affinity = "NONE"
  timeout_sec      = 30
}
# terraform import google_compute_backend_service.wakapi_backend_service projects/wakapi-project-bunyakorn/global/backendServices/wakapi-backend-service
