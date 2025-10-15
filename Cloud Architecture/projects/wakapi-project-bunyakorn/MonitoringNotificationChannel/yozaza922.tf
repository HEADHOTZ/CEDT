resource "google_monitoring_notification_channel" "yozaza922" {
  display_name = "yozaza922"
  enabled      = true

  labels = {
    email_address = "yozaza922@gmail.com"
  }

  project = "wakapi-project-bunyakorn"
  type    = "email"

  user_labels = {
    managed-by-cnrm = "true"
  }
}
# terraform import google_monitoring_notification_channel.yozaza922 wakapi-project-bunyakorn projects/wakapi-project-bunyakorn/notificationChannels/1573980428104000411
