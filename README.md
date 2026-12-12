# platform

This stage is inspired from `1-org` from [Google Cloud Foundations](https://docs.cloud.google.com/architecture/blueprints/security-foundations/deployment-methodology).

It is intended to be run from an HCP Terraform workspace connected to this repository.

This module creates the following state.

- `kevin-labs/`
  - `infra-pipeline`

The identity running Terraform needs the following permissions:

- `roles/resourcemanager.organizationViewer` on the organization.
- `roles/resourcemanager.folderCreator` on the organization and
  `roles/resourcemanager.folderAdmin` on the `platform` folder to manage its
  lifecycle and provide the folder access required to create projects.
