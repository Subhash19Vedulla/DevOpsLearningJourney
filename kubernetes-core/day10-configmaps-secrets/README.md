## What I learned today

- **ConfigMap:** stores non-sensitive configuration as key-value pairs. Pods can use
  it as environment variables (`configMapKeyRef`, `envFrom`), command-line args, or
  mounted files (via a `configMap` volume). Values are read when the pod starts, so
  env vars need a pod restart to pick up changes.
- **Secret:** stores sensitive data (passwords, tokens, credentials). Values are
  Base64-encoded, which is NOT encryption, so access must be restricted with RBAC
  and encryption at rest should be enabled. Consumed like a ConfigMap, using
  `secretKeyRef`/`secretRef` or a `secret` volume.
- **Best practice:** keep real secrets in an external secret manager (Azure Key Vault,
  HashiCorp Vault) and sync them into the cluster. Never commit them to Git.
- **Volumes:** defined at the pod level (`spec.volumes`) and mounted per container
  (`volumeMounts`). `subPath` mounts a single file without hiding the rest of the folder.