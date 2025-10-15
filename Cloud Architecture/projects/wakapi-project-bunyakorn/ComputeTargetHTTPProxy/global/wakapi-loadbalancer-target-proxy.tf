resource "google_compute_target_http_proxy" "wakapi_loadbalancer_target_proxy" {
  name    = "wakapi-loadbalancer-target-proxy"
  project = "wakapi-project-bunyakorn"
  url_map = "https://www.googleapis.com/compute/v1/projects/wakapi-project-bunyakorn/global/urlMaps/wakapi-loadbalancer"
}
# terraform import google_compute_target_http_proxy.wakapi_loadbalancer_target_proxy projects/wakapi-project-bunyakorn/global/targetHttpProxies/wakapi-loadbalancer-target-proxy
