resource "google_folder" "nonprod" {
  display_name = "nonprod"
  parent       = "folders/${google_folder.platform.folder_id}"
}

// Add other needed stuff related to environments, down the line.
