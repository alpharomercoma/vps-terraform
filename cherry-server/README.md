# Cherry Servers Server — Terraform

Infrastructure-as-Code for provisioning a [Cherry Servers](https://www.cherryservers.com/)
cloud server using Terraform and the official
[`cherryservers/cherryservers`](https://registry.terraform.io/providers/cherryservers/cherryservers/latest/docs)
provider ([source on GitHub](https://github.com/cherryservers/terraform-provider-cherryservers)).

## Layout

| File                       | Purpose                                                   |
| -------------------------- | --------------------------------------------------------- |
| `versions.tf`              | Terraform & provider version constraints                  |
| `variables.tf`             | Input variables (typed, with defaults and validation)     |
| `main.tf`                  | Provider config + `cherryservers_server` resource         |
| `outputs.tf`               | Useful outputs (IDs, IPs, state, pricing)                 |
| `terraform.tfvars.example` | Sample variable overrides (copy to `terraform.tfvars`)    |
| `.terraform.lock.hcl`      | Provider dependency lock (committed after `terraform init`)|

## Prerequisites

- [Terraform](https://developer.hashicorp.com/terraform/install) >= 1.3
- A Cherry Servers account and an existing **project** (you need its numeric `project_id`)

## Credentials

The provider reads the API token from environment variables — it is **never** stored in
any file in this repo. Create a token in the
[Cherry Servers portal](https://portal.cherryservers.com/settings/api-keys), then export
one of:

```bash
export CHERRY_AUTH_TOKEN="<your api token>"
# or the legacy variable name:
export CHERRY_AUTH_KEY="<your api token>"
```

The empty `provider "cherryservers" {}` block falls back to these automatically.

> ⚠️ Treat the token like a password. If it is ever exposed, revoke it in the portal and
> generate a new one.

## Usage

```bash
terraform init      # download the provider (first time only)
terraform fmt       # format the configuration
terraform validate  # check the configuration is valid
terraform plan      # preview changes
terraform apply     # create / update the server (billable!)
terraform destroy   # tear down the server
```

`project_id` is required and has no default. Provide it (and any other overrides) via a
`terraform.tfvars` file:

```bash
cp terraform.tfvars.example terraform.tfvars
# edit terraform.tfvars (set your project_id), then:
terraform apply
```

## Variables

| Variable        | Type           | Default                  | Description                                     |
| --------------- | -------------- | ------------------------ | ----------------------------------------------- |
| `project_id`    | `number`       | _(required)_             | Cherry Servers project ID the server belongs to |
| `plan`          | `string`       | `"B1-1-1gb-20s-shared"`  | Server plan slug                                |
| `region`        | `string`       | `"LT-Siauliai"`          | Region slug                                     |
| `image`         | `string`       | `"ubuntu_22_04"`         | OS image slug (re-install on change)            |
| `hostname`      | `string`       | `"cherry-server-1"`      | Server hostname                                 |
| `ssh_key_ids`   | `set(string)`  | `[]`                     | SSH key IDs allowed to log in (re-install)      |
| `spot_instance` | `bool`         | `false`                  | Provision as a spot instance                    |
| `cycle`         | `string`       | `"hourly"`               | Billing cycle: `"hourly"` or `"monthly"`        |
| `tags`          | `map(string)`  | `{}`                     | Key/value metadata for the server               |

Valid `plan`, `region`, and `image` slugs come from the Cherry Servers API
([plans](https://api.cherryservers.com/doc/#tag/Plans/operation/get-plans),
[regions](https://api.cherryservers.com/doc/#tag/Regions/operation/get-regions)).

## Outputs

| Output         | Description                                                      |
| -------------- | --------------------------------------------------------------- |
| `server_id`    | Cherry Servers server ID                                        |
| `hostname`     | Hostname assigned to the server                                 |
| `ip_addresses` | All attached IP addresses (address, family, CIDR, type)         |
| `public_ips`   | Public/floating IP addresses (filtered from `ip_addresses`)     |
| `power_state`  | Power state, e.g. `Powered on`                                  |
| `state`        | Provisioning state, e.g. `pending` / `active`                   |
| `pricing`      | Server price and currency                                       |

Connect once provisioned:

```bash
ssh root@$(terraform output -json public_ips | jq -r '.[0]')
```

## Notes

- The required server inputs per the provider schema are `plan`, `project_id`, and `region`.
- Changing `image`, `ssh_key_ids`, `os_partition_size`, or `user_data` triggers a server
  **re-install**, which only happens if you add `allow_reinstall = true` to the resource in
  `main.tf`. The private IP may change on re-install.
- `.gitignore` excludes `*.tfstate*`, `.terraform/`, and `*.tfvars`. State files can contain
  sensitive data and must never be committed; `.terraform.lock.hcl` **is** committed (once
  generated) so provider versions are reproducible.
- A Cherry Servers server bills continuously once created. Run `terraform destroy` when you
  no longer need it.
