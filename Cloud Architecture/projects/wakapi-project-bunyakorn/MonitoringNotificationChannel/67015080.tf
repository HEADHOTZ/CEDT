resource "google_monitoring_notification_channel" "67015080" {
  display_name = "67015080"
  enabled      = true

  labels = {
    email_address = "67015080@kmitl.ac.th"
  }

  project = "wakapi-project-bunyakorn"
  type    = "email"

  user_labels = {
    managed-by-cnrm = "true"
  }
}
# terraform import google_monitoring_notification_channel.67015080 wakapi-project-bunyakorn projects/wakapi-project-bunyakorn/notificationChannels/17525149108534340975
