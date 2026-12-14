What I learned today:

- **State locking:** stops two runs from modifying the same state at once. The lock
  is taken when a run starts and released when it finishes. It's provided by the
  remote backend (local state can't protect against other users).
- **State file:** never edit it by hand (use `terraform state` commands if needed).
  Keep it in shared, encrypted remote storage with restricted access, since it can
  contain sensitive values in plain text.
- **Workspaces:** each workspace has its own state file, so I can run the same code
  for dev and prod without them overwriting each other. This separates state, not
  infrastructure, so resource names must differ per environment. Check
  `terraform workspace show` before applying.
- **Import:** brings a resource that already exists (created outside Terraform) under
  Terraform management. I wrote a resource block with the required arguments
  (metadata name and namespace), then ran
  `terraform import kubernetes_config_map.app_settings <namespace>/<name>`.
  Import only updates state, so I then ran `terraform plan` and filled in the config
  until it showed no changes.