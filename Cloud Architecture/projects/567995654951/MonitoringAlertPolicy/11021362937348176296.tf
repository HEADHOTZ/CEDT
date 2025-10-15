resource "google_monitoring_alert_policy" "11021362937348176296" {
  combiner = "OR"

  conditions {
    condition_threshold {
      aggregations {
        alignment_period     = "60s"
        cross_series_reducer = "REDUCE_MAX"
        per_series_aligner   = "ALIGN_MEAN"
      }

      comparison      = "COMPARISON_GT"
      duration        = "0s"
      filter          = "resource.type = \"gce_instance\" AND metric.type = \"compute.googleapis.com/instance/cpu/utilization\" AND metadata.system_labels.instance_group = \"instance-group-1\""
      threshold_value = 0.6

      trigger {
        count = 1
      }
    }

    display_name = "VM Instance - CPU utilization"
  }

  display_name = "67015080 CPU ALERT"

  documentation {
    content   = "67015080 โย"
    mime_type = "text/markdown"
  }

  enabled               = true
  notification_channels = ["projects/wakapi-project-bunyakorn/notificationChannels/1573980428104000411"]
  project               = "567995654951"

  user_labels = {
    managed-by-cnrm = "true"
  }
}
# terraform import google_monitoring_alert_policy.11021362937348176296 567995654951 projects/567995654951/alertPolicies/11021362937348176296
