resource "google_folder" "kevin_labs" {
  display_name = "kevin-labs"
  parent       = "organizations/${var.org_id}"
}
