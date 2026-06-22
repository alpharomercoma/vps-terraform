# Kamatera Server — Terraform

Infrastructure-as-Code for provisioning a [Kamatera](https://www.kamatera.com/) cloud
server using Terraform and the official
[`Kamatera/kamatera`](https://registry.terraform.io/providers/Kamatera/kamatera/latest/docs)
provider.

> The initial server specification (datacenter, OS image, CPU/RAM/disk sizing and pricing)
> was worked out with the
> [Kamatera Server Config Generator](https://kamatera.github.io/kamateratoolbox/serverconfiggen.html)
> (part of the [Kamatera Toolbox](https://kamatera.github.io/kamateratoolbox/)), then
> translated into the typed, validated variables in `variables.tf`.

## Layout

| File                      | Purpose                                                       |
| ------------------------- | ------------------------------------------------------------- |
| `versions.tf`             | Terraform & provider version constraints                      |
| `variables.tf`            | Input variables (typed, with defaults and validation)         |
| `main.tf`                 | Provider config + `kamatera_server` resource                  |
| `outputs.tf`              | Useful outputs (IPs, price, generated password)               |
| `terraform.tfvars.example`| Sample variable overrides (copy to `terraform.tfvars`)        |
| `.terraform.lock.hcl`     | Provider dependency lock (committed, do not edit by hand)     |

## Prerequisites

- [Terraform](https://developer.hashicorp.com/terraform/install) >= 1.3
- A Kamatera account with an API key

## Credentials

The provider reads credentials from environment variables — they are **never** stored in
any file in this repo. Create an API key in the
[Kamatera Console](https://console.kamatera.com) under **My Cloud → API Keys**, then export:

```bash
export KAMATERA_API_CLIENT_ID="<your client id>"
export KAMATERA_API_SECRET="<your secret>"
```

> ⚠️ The API secret is shown only once at creation time. If a key is ever exposed, delete it
> in the console and generate a new one.

## Usage

```bash
terraform init      # download the provider (first time only)
terraform fmt       # format the configuration
terraform validate  # check the configuration is valid
terraform plan      # preview changes
terraform apply     # create / update the server (billable!)
terraform destroy   # tear down the server
```

To customize the server, copy the example tfvars and edit it:

```bash
cp terraform.tfvars.example terraform.tfvars
# edit terraform.tfvars, then:
terraform apply
```

## Variables

| Variable        | Type           | Default                              | Description                              |
| --------------- | -------------- | ------------------------------------ | ---------------------------------------- |
| `server_name`   | `string`       | `"my-server"`                        | Server name (letters, digits, `-`, `.`)  |
| `datacenter_id` | `string`       | `"AS"`                               | Datacenter (AS = Hong Kong/Asia)         |
| `image_id`      | `string`       | `"6000C293223080017b150b6f15ccf71c"` | OS image ID                              |
| `cpu_type`      | `string`       | `"B"`                                | CPU type: A, B, T, or D                  |
| `cpu_cores`     | `number`       | `1`                                  | Number of CPU cores                      |
| `ram_mb`        | `number`       | `1024`                               | RAM in MB                                |
| `disk_sizes_gb` | `list(number)` | `[10]`                               | Disk sizes in GB (one entry per disk)    |
| `billing_cycle` | `string`       | `"hourly"`                           | `"hourly"` or `"monthly"`                |

## Outputs

| Output               | Description                                                            |
| -------------------- | ---------------------------------------------------------------------- |
| `server_id`          | Kamatera server ID                                                     |
| `internal_server_id` | Internal Kamatera server UUID                                          |
| `public_ips`         | Public IP address(es)                                                  |
| `private_ips`        | Private IP address(es)                                                 |
| `price_hourly_on`    | Hourly price (USD) while powered on                                    |
| `generated_password` | Auto-generated root password (**sensitive**)                           |

The password is sensitive and hidden in normal output. Retrieve it explicitly with:

```bash
terraform output -raw generated_password
```

Then connect: `ssh root@$(terraform output -json public_ips | jq -r '.[0]')`

## Security notes

- `.gitignore` excludes `*.tfstate*`, `.terraform/`, and `*.tfvars` — state files contain
  the server's generated password and must never be committed.
- `.terraform.lock.hcl` **is** committed (best practice) so provider versions are reproducible.
- A Kamatera server bills continuously once created (`hourly`/`monthly`). Run
  `terraform destroy` when you no longer need it.
