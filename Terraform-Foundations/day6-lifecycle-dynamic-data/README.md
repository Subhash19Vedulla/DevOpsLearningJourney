What I learned today:


- **lifecycle:** a block inside a resource that changes how Terraform treats it.
  - `create_before_destroy`: create the replacement first, then delete the old one.
  - `prevent_destroy`: any plan that would destroy the resource fails (guardrail).
  - `ignore_changes = [...]`: ignore drift on the listed attributes.
- **data source:** a `data` block that only reads information about something that
  already exists and isn't managed by this configuration (read with `data.<type>.<name>`).
  Unlike a resource, it never creates, updates, or destroys anything.
- **dynamic blocks:** generate repeated nested blocks inside a single resource (like
  multiple `port` or `env` blocks) using `for_each`. The current item is read with
  `<block_name>.value`. This differs from `for_each` on a resource, which creates
  multiple resources.