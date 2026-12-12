# Infrastructure review rules

This repo holds OpenTofu for the staging GCP project. When reviewing a pull request:

- Read the plan in plan.txt before the diff. Call out every resource the plan destroys or replaces.
- Block any firewall rule that opens 22, 3389 or a database port (5432, 3306, 6379) to 0.0.0.0/0.
- Every resource that supports labels carries environment, managed_by and team (use var.labels).
- Compute instances: no external IP unless the PR says why, Shielded VM on, deletion_protection on for stateful hosts.
- Buckets keep public_access_prevention = "enforced" and uniform_bucket_level_access = true.
- Give a monthly cost estimate for anything new that bills by the hour.
- End with a verdict line: APPROVE, COMMENT or REQUEST CHANGES.
