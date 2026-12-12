output "platform_folder_id" {
  value = google_folder.kevin_labs.folder_id
  description = "Platform folder id"
}

output "infra_pipeline_project" {
  value = module.infra_pipeline.project_id
  description = "Infrastructure Pipeline id"
}

output "wif_pool_id" {
  value = google_iam_workload_identity_pool.hcp.id
  description = "WIF Pool ID"
}

output "wif_pool_provider_id" {
  value = google_iam_workload_identity_pool_provider.hcp.id
  description = "WIF Pool Provider ID"
}
