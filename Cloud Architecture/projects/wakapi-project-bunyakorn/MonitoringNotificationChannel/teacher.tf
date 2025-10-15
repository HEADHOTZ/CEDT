resource "google_monitoring_notification_channel" "teacher" {
  display_name = "teacher"
  enabled      = true

  labels = {
    email_address = "parinya.ek@kmitl.ac.th"
  }

  project = "wakapi-project-bunyakorn"
  type    = "email"

  user_labels = {
    managed-by-cnrm = "true"
  }
}
# terraform import google_monitoring_notification_channel.teacher wakapi-project-bunyakorn projects/wakapi-project-bunyakorn/notificationChannels/11057909060742352838
