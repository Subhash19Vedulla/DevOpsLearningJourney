What I did today:

- Created two workspaces, `dev` and `prod`. Each has its own state file, so the
  environments don't overwrite each other.
- Built a reusable microservice module and called it with `for_each` over a map
  of microservices (`user-service`, `order-service`), creating a Deployment and
  Service for each without copy-pasting code.
- Added `lifecycle` guardrails: `create_before_destroy` to reduce downtime when a
  resource is replaced, and `prevent_destroy` to block accidental deletion.
- Set up a GitHub Actions workflow that runs `terraform fmt -check` and
  `terraform validate` on every push, so formatting and syntax errors are caught
  early (it doesn't deploy anything).