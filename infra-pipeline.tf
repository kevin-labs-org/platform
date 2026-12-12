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

resource "google_iam_workload_identity_pool" "hcp" {
  project                   = module.infra_pipeline.project_id
  workload_identity_pool_id = "hcp-terraform"
}

resource "google_iam_workload_identity_pool_provider" "hcp" {
  project                            = module.infra_pipeline.project_id
  workload_identity_pool_id          = google_iam_workload_identity_pool.hcp.workload_identity_pool_id
  workload_identity_pool_provider_id = "hcp-terraform-oidc"

  attribute_mapping = {
    "google.subject"          = "assertion.sub"
    "attribute.terraform_org" = "assertion.terraform_organization_name"
    # org:project:workspace:run_phase, used to bind plan and apply separately
    "attribute.ws_phase" = "assertion.terraform_organization_name + ':' + assertion.terraform_project_name + ':' + assertion.terraform_workspace_name + ':' + assertion.terraform_run_phase"
  }

  attribute_condition = "assertion.terraform_organization_name == 'kevin-labs'"

  oidc {
    issuer_uri = "https://app.terraform.io"
  }
}

