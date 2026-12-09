module "infra_pipeline" {
  source  = "terraform-google-modules/project-factory/google"
  version = "~> 18.3"

  folder_id       = google_folder.kevin_labs.id
  billing_account = var.billing_account_id
  name            = "lol-service"

  activate_apis = [
    "compute.googleapis.com",
  ]
}

resource "google_service_account" "lol_service" {
  project      = module.infra_pipeline.project_id
  account_id   = "lol-service"
}

resource "google_project_iam_member" "sa_roles" {
  for_each = toset([
    "roles/storage.admin",
    "roles/bigquery.dataEditor"
  ])
  project = module.infra_pipeline.project_id
  member  = "serviceAccount:${google_service_account.lol_service.email}"
  role    = each.value
}
