# platform

A root module for abstract org environments. Steps `1-org`, `2-environments`
from [Google Cloud Foundations](https://docs.cloud.google.com/architecture/blueprints/security-foundations/deployment-methodology).

It is intended to be run from an HCP Terraform workspace connected to this repository.

This module creates the following state.

- `platform/`
  - `infra-pipeline`
  - `prod/` (TO BE ADDED IN THE FUTURE)
  - `nonprod/`
  - `develop/` (TO BE ADDED IN THE FUTURE)
  - Any other concerns needed down the line e.g. logging and networking or whatever.

The identity running Terraform needs the following permissions:

- `roles/resourcemanager.organizationViewer` on the organization.
- `roles/resourcemanager.folderCreator` on the organization and
  `roles/resourcemanager.folderAdmin` on the `platform` folder to manage its
  lifecycle and provide the folder access required to create projects.
