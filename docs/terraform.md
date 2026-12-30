# Terraform

`terraform/media` holds all of this category's Terraform, whichever providers it needs. The Terrakube workspace `homelab-media`, declared in `terraform/terrakube` in `homelab-platform`, runs it with Terraform 1.11.3. A release that changes the folder starts a Terraform plan, which is applied once it's approved in Terrakube.

- `versions.tf`: the `terraform` block, with every provider pinned to an exact version.
- `variables.tf`: the input variables.
- `providers.tf`: the provider blocks.
- `<app>.tf`: the app's module, given its values from 1Password.
- `modules/<app>/`: the app's resources. A module of its own lets the tests plan them without 1Password.
- `tests/<app>.tftest.hcl`: the app's tests.

Names follow `docs/naming-convention.md`, which also covers UniFi and PagerDuty names.
