resource "google_compute_security_policy" "default_security_policy_for_wakapi_backend_service" {
  description = "Default security policy for: wakapi-backend-service"
  name        = "default-security-policy-for-wakapi-backend-service"
  project     = "wakapi-project-bunyakorn"

  rule {
    action = "allow"

    match {
      config {
        src_ip_ranges = ["*"]
      }

      versioned_expr = "SRC_IPS_V1"
    }

    priority = 2147483647
  }

  rule {
    action      = "throttle"
    description = "Default rate limiting rule"

    match {
      config {
        src_ip_ranges = ["*"]
      }

      versioned_expr = "SRC_IPS_V1"
    }

    priority = 2147483646

    rate_limit_options {
      conform_action = "allow"
      enforce_on_key = "IP"
      exceed_action  = "deny(403)"

      rate_limit_threshold {
        count        = 500
        interval_sec = 60
      }
    }
  }

  type = "CLOUD_ARMOR"
}
# terraform import google_compute_security_policy.default_security_policy_for_wakapi_backend_service projects/wakapi-project-bunyakorn/global/securityPolicies/default-security-policy-for-wakapi-backend-service
