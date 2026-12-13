# holden4ustudio-infra

Terraform for the holden4ustudio POS platform.

| Path | What |
|---|---|
| `modules/gcp/*` | Reusable GCP modules: APIs, GKE Autopilot, static IP, IAP access, budget |
| `modules/k8s/argocd` | Cloud-neutral: Argo CD via Helm + its Applications (works on GKE/EKS/AKS) |
| `modules/aws/`, `modules/azure/` | Planned: same jobs on EKS / AKS |
| `envs/gcp-prod` | Live GCP environment (project `holden4ustudio-pos-482113`) |

## Not managed here (on purpose)
- **App deployment**: Argo CD deploys `cemali/holden4ustudio-POS-gitops` (Ingress, cert, IAP BackendConfig live there). Terraform only installs Argo CD and declares the `pos-server` Application.
- **GoDaddy DNS** A record `pos` → `pos_ip_address` output.
- **IAP OAuth client** (Google deprecated the API to create it) and the `pos/pos-iap-oauth` Kubernetes secret.

## Use (Git Bash)
```bash
gcloud auth application-default login        # once per machine
cd envs/gcp-prod
terraform init
terraform fmt -recursive ../..
terraform validate
terraform plan -out=tfplan                   # READ IT before applying
terraform apply tfplan
```

## Safety
- State: `gs://holden4ustudio-pos-482113-tfstate/gcp-prod` (private, versioned, locked during runs). Never commit `*.tfstate`.
- The cluster and static IP have `prevent_destroy`; a plan that would replace them fails instead.
- Apply only when the plan shows **0 to destroy** and nothing "must be replaced".
