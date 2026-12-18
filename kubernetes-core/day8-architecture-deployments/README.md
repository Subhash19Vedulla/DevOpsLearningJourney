## What I learned today

### Kubernetes architecture

**Control plane**
- **kube-apiserver:** front door of the cluster. Authenticates, validates and processes
  all requests (kubectl, Terraform) and is the only component that talks to etcd.
- **etcd:** consistent distributed key-value store holding the cluster's state.
- **kube-scheduler:** picks a node for each unscheduled pod based on resource requests
  and constraints.
- **kube-controller-manager:** runs the controllers that reconcile actual state with
  desired state (e.g. recreating missing pods).

**Worker node**
- **kubelet:** node agent that gets pod specs from the API server and tells the
  container runtime (containerd) to start and monitor containers.
- **kube-proxy:** implements Service networking rules on each node.
- **Container runtime:** actually runs the containers.

### Workloads
- **Pod:** smallest deployable unit, wraps one or more containers.
- **ReplicaSet:** keeps the desired number of pods running and replaces failed ones.
- **Deployment:** manages ReplicaSets to provide declarative rolling updates and rollbacks.
- **maxUnavailable:** limits how many pods can be down during a rolling update.
  Together with `maxSurge` and readiness probes, it helps avoid downtime.