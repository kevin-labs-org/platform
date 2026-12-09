output "folder_id" {
  value = google_folder.platform.folder_id
  description = "Platform folder id"
}

output "infra_pipeline_project" {
  description = "Infrastructure Pipeline id"
  value = module.infra_pipeline.project_id
}

output "nonprod_folder" {
  value = google_folder.nonprod.folder_id
  description = "Nonprod folder id"
}

