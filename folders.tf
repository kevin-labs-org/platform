resource "google_folder" "platform" {
  display_name = "platform"
  parent       = "organizations/${var.org_id}"
}
