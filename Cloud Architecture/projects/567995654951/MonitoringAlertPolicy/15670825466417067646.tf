resource "google_monitoring_alert_policy" "15670825466417067646" {
  combiner = "OR"

  conditions {
    condition_threshold {
      aggregations {
        alignment_period   = "60s"
        per_series_aligner = "ALIGN_MAX"
      }

      comparison      = "COMPARISON_GT"
      duration        = "0s"
      filter          = "resource.type = \"gce_instance\" AND metric.type = \"compute.googleapis.com/instance/cpu/utilization\" AND metadata.system_labels.instance_group = \"unmanaged-group\""
      threshold_value = 0.9

      trigger {
        count = 1
      }
    }

    display_name = "VM Instance - CPU utilization"
  }

  display_name = "HIGH CPU ON UNMANAGED"

  documentation {
    content   = "Unmanaged Test"
    mime_type = "text/markdown"
  }

  enabled               = true
  notification_channels = ["projects/wakapi-project-bunyakorn/notificationChannels/1573980428104000411"]
  project               = "567995654951"

  user_labels = {
    managed-by-cnrm = "true"
  }
}
# terraform import google_monitoring_alert_policy.15670825466417067646 567995654951 projects/567995654951/alertPolicies/15670825466417067646
