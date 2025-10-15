resource "google_compute_global_forwarding_rule" "wakapi_lb_frontend" {
  ip_address  = "34.144.235.19"
  ip_protocol = "TCP"
  ip_version  = "IPV4"

  labels = {
    managed-by-cnrm = "true"
  }

  load_balancing_scheme = "EXTERNAL"
  name                  = "wakapi-lb-frontend"
  port_range            = "80-80"
  project               = "wakapi-project-bunyakorn"
  target                = "https://www.googleapis.com/compute/beta/projects/wakapi-project-bunyakorn/global/targetHttpProxies/wakapi-loadbalancer-target-proxy"
}
# terraform import google_compute_global_forwarding_rule.wakapi_lb_frontend projects/wakapi-project-bunyakorn/global/forwardingRules/wakapi-lb-frontend
