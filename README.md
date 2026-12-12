# claude-infra-review

Companion repo for the computingforgeeks.com guide
[Set Up Claude Code in GitHub Actions for Infrastructure Review](https://computingforgeeks.com/claude-code-github-actions-infrastructure/).

- `main`: a small OpenTofu stack for a staging GCP project (VPC, subnet, backups bucket) and the review rules in `CLAUDE.md`.
- `add-staging-postgres`: the test pull request. It opens SSH and PostgreSQL to the internet, gives the VM a public IP,
  replaces the subnet and relaxes the bucket's public access prevention. The review should catch all of it.
- `.github/workflows/claude-review.yml` (from the guide): runs `tofu plan`, then `anthropics/claude-code-action@v1` on every PR that touches `.tf` files.

To use it you need the Claude GitHub App on the repo, an `ANTHROPIC_API_KEY` secret, and the repository variables
`GCP_WIF_PROVIDER`, `GCP_PLAN_SA` and `GCP_PROJECT_ID` for a read-only planning service account.

MIT licensed.
