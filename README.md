# claude-infra-review

Companion repo for the computingforgeeks.com guide
[Set Up Claude Code in GitHub Actions for Infrastructure Review](https://computingforgeeks.com/claude-code-github-actions-infrastructure/).

- `main`: a small OpenTofu stack for a staging GCP project (VPC, subnet, backups bucket), a GCS state backend in `backend.tf`
  and the review rules in `CLAUDE.md`.
- `add-staging-postgres`: the test pull request. It opens SSH and PostgreSQL to the internet, gives the VM a public IP,
  replaces the subnet and relaxes the bucket's public access prevention. The review should catch all of it.
- The workflow is in the guide: save it as `.github/workflows/claude-review.yml`. It runs `tofu plan` in one job and
  `anthropics/claude-code-action@v1` in a second job that never sees the GCP credentials.

Set the bucket in `backend.tf` to your own state bucket. To use the workflow you need the Claude GitHub App on the repo,
an `ANTHROPIC_API_KEY` secret, and the repository variables `GCP_WIF_PROVIDER`, `GCP_PLAN_SA` and `GCP_PROJECT_ID`
for a read-only planning service account.

MIT licensed.
