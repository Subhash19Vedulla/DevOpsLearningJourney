What I learned today:


- **Locals** are named values defined inside the configuration (read with `local.<name>`).
  Unlike variables, they can't be set from outside. They are used to avoid repeating
  names, labels, and other expressions.
- **merge()** combines maps. I used it to add a specific label (like `app = each.key`)
  on top of the shared `common_labels`.
- **for_each** creates one copy of a resource for each item in a map or set. With
  `each.key` and `each.value`, one block created a Deployment and a Service for every
  microservice, with no copy-pasting.