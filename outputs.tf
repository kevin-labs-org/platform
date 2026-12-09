output "folder_id" {
  value = google_folder.kevin_labs.folder_id
  description = "Platform folder id"
}

output "infra_pipeline_project" {
  description = "Infrastructure Pipeline id"
  value = module.infra_pipeline.project_id
}

output "infra_pipeline_service_account" {
  description = "Infrastructure Pipeline Service Account"
  value = google_service_account.lol_service
}

output "nonprod_folder" {
  value = google_folder.nonprod.folder_id
  description = "Nonprod folder id"
}
