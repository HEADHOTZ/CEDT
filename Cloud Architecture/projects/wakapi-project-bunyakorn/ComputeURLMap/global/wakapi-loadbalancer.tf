resource "google_compute_url_map" "wakapi_loadbalancer" {
  default_service = "https://www.googleapis.com/compute/v1/projects/wakapi-project-bunyakorn/global/backendServices/wakapi-backend-service"
  name            = "wakapi-loadbalancer"
  project         = "wakapi-project-bunyakorn"
}
# terraform import google_compute_url_map.wakapi_loadbalancer projects/wakapi-project-bunyakorn/global/urlMaps/wakapi-loadbalancer
