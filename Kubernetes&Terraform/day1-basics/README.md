What I learned and implemented today:

I got to know how exactly terraform works and why we use it.
We are eliminating manual way of creating and destroying infrastructure.
HCL(Hashicorp Config Language) is the syntax we use.
Key components - "Providers" helps terraform to communicate with infra providers such as AWS, Azure, GCP, Kubernetes etc and "State File" is memory of Terraform which maps resource name in tf file to cloud or cluster.
Impelmented -> I created namespace called platform-dev(id - platform_dev)and a ResourceQuota within the namespace which can utmost have 10 pods, 2 CPUs and 2 Gigs of memory along with a ConfigMap which holds non-sensetive or non-secretive ENVs which pods can use. Also implicit dependencies using namespace's reference which I created in platform-dev, and drift detection.