# CLAUDE.md

Terraform project that provisions a single Kamatera cloud server via the official
`Kamatera/kamatera` provider.

## Files
- `versions.tf` — Terraform (`>= 1.3`) and provider (`~> 0.9.4`) constraints.
- `variables.tf` — typed, validated inputs with defaults matching the live server.
- `main.tf` — empty `provider "kamatera" {}` + `kamatera_server.my_server` resource.
- `outputs.tf` — IPs, price, and the sensitive `generated_password`.
- `terraform.tfvars.example` — committed sample; real `terraform.tfvars` is gitignored.

## Authentication
Credentials come from environment variables — never put them in files:
`KAMATERA_API_CLIENT_ID` and `KAMATERA_API_SECRET`.

## Conventions / constraints
- Server `name` allows only letters, digits, `-`, and `.` (no underscores — the provider
  rejects them).
- State files (`*.tfstate*`) contain the server's root password — gitignored, never commit.
  `.terraform.lock.hcl` IS committed.
- There is a live deployed server. Keep the resource address `kamatera_server.my_server`
  and variable defaults aligned with the deployed values so `terraform plan` stays a no-op
  unless an intentional change is being made.
- Workflow: `terraform fmt` → `terraform validate` → `terraform plan` before any apply.
  `apply`/`destroy` affect real, billable infrastructure.
