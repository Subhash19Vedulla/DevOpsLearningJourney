
Week 2 Capstone: 3-Tier Microservices Platform on Kubernetes

A production-style 3-tier Kubernetes architecture (Frontend → Backend API → PostgreSQL) built with declarative manifests, featuring persistent storage, automated HPA scaling, Layer 7 Ingress routing, and least-privilege RBAC.

Architecture Flow

Client (shop.local) → NGINX Ingress (/ → storefront-svc, /api → orders-api-svc) → Orders API (HPA: 2–5 pods, Probes, Resource Limits) → PostgreSQL StatefulSet (Headless DNS + 1Gi PVC)

Manifest Structure

• 01-namespace.yaml — Isolated shop-platform namespace.
• 02-config-secrets.yaml — Externalized app config (ConfigMap) and DB credentials (Secret).
• 03-postgres-stateful.yaml — PostgreSQL StatefulSet, Headless Service (clusterIP: None), and 1Gi PersistentVolumeClaim.
• 04-backend-api.yaml — orders-api Deployment (maxUnavailable: 0, Readiness/Liveness probes, CPU/Memory limits), ClusterIP Service, and HorizontalPodAutoscaler (60% CPU target).
• 05-frontend-web.yaml — storefront-ui Deployment and internal ClusterIP Service.
• 06-ingress-rbac.yaml — NGINX Ingress path routing and read-only ServiceAccount (sre-observer-sa via Role + RoleBinding).

Quick Start & Verification

powershell
# 1. Enable required addons & deploy stack
minikube addons enable metrics-server
minikube addons enable ingress
kubectl apply -f .

# 2. Verify resources, storage, and RBAC permissions
kubectl get all,pvc,ingress -n shop-platform
kubectl auth can-i get hpa -n shop-platform --as=system:serviceaccount:shop-platform:sre-observer-sa
kubectl auth can-i delete statefulsets -n shop-platform --as=system:serviceaccount:shop-platform:sre-observer-sa

# 3. Clean up
kubectl delete -f 01-namespace.yaml
