# iac

DigitalOcean and Porkbun DNS infrastructure for [openlxx.org](https://openlxx.org), managed with Terraform.

See [AGENTS.md](AGENTS.md) for coding standards, Makefile rules, and CI conventions.

## Layout

```text
digitalocean/main/   root module
bootstrap/           private DigitalOcean Spaces state bucket script and recovery docs
.github/workflows/   check, plan, apply, and CodeQL (actions) workflows
```

## What is deployed

`digitalocean/main/` manages:

- the `OpenLXX` DigitalOcean Project and the operator SSH key
- the openlxx.org Droplet (`openlxx.org-0`, `s-1vcpu-2gb`, `sfo2`), its Reserved IP, and a Cloud Firewall
  allowing inbound TCP `22`, `80` and `443` only
- the review council's managed Postgres 18 cluster (`openlxx-postgres`)
- `openlxx-recordings`, a private, versioned Space for the pronunciations recorded by the review
  council ([openlxx.org#470](https://github.com/openlxx/openlxx.org/issues/470)); old versions and
  deleted recordings expire after 30 days
- the Porkbun DNS records for `openlxx.org` and `openseptuagint.org`

All but the Space and the firewalls were made by hand and imported. What runs on the Droplet, and the database's schema,
belong to [openlxx.org](https://github.com/openlxx/openlxx.org#deployment), not here.

## Getting started

Prerequisites:

```bash
brew install terraform tflint jq make node
npm ci
```

On macOS use `gmake` instead of `make` (macOS ships GNU Make 3.81, and the Makefile requires 3.82+
for `.ONESHELL:`).

### 1. Configure local credentials

Copy `.env.template` to `.env` (gitignored) and fill in your DigitalOcean and Porkbun
credentials. The template links to where each one is made.

```bash
cp .env.template .env
```

### 2. Bootstrap the remote state Space (once)

```bash
gmake bootstrap
gmake bootstrap/doctor
```

See [bootstrap/README.md](bootstrap/README.md) for details and state recovery instructions.

### 3. Plan and verify locally

```bash
gmake init
gmake plan
gmake plan/show
gmake check
```

### 4. Set the GitHub environment secrets

Do this before pushing to `main`, because a push to `main` applies. With `.env` filled in:

```bash
gh api -X PUT repos/openlxx/iac/environments/production
gh secret set --env production --env-file .env --repo openlxx/iac
gh secret list --env production --repo openlxx/iac
```

### 5. Apply through CI

Push or merge to `main`. `.github/workflows/apply.yml` plans and applies in a single job using the
`production` environment secrets (`DIGITALOCEAN_TOKEN`, `SPACES_ACCESS_KEY_ID`,
`SPACES_SECRET_ACCESS_KEY`, `PORKBUN_API_KEY`, and `PORKBUN_SECRET_KEY`).

## The site's key for the recordings Space

Terraform doesn't make this key, because its secret would be stored in the state. After the first
apply, make it by hand under [Spaces access keys](https://cloud.digitalocean.com/account/api/spaces):
choose **Limited Access**, only the `openlxx-recordings` bucket, with **Read/Write/Delete**. Give that
key to the site's server, never the Full Access key used here.
