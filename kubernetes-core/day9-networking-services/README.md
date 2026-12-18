## What I learned today

- **Service:** pods get new IPs whenever they restart or are replaced, so calling
  them directly by IP breaks. A Service gives a group of pods (chosen by a label
  selector) one stable IP and DNS name, and load-balances traffic across the
  healthy pods.
- **Service types:** decide who can reach the Service. ClusterIP = inside the
  cluster only, NodePort = a port on every node, LoadBalancer = external load balancer.
- **CoreDNS:** the cluster's DNS server (runs in `kube-system`). It resolves Service
  names like `<svc>.<namespace>.svc.cluster.local` to ClusterIPs, so pods find each
  other by name. It only handles in-cluster name resolution. Exposing apps to
  end users is done by Service types or Ingress.
- Deployed two services and tested communication between them.