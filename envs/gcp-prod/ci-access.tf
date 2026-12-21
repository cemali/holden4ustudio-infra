# Read-only access for the GitHub Actions `terraform plan` (drift check).

module "github_wif" {
  source = "../../modules/gcp/github-wif"

  project_id           = var.project_id
  github_owner_id      = var.github_owner_id
  github_repository_id = var.github_repository_id
  state_bucket         = var.state_bucket
  billing_account      = var.billing_account

  depends_on = [module.services]
}

# Helm keeps each release's record as a Secret in the release namespace, so
# refreshing the Argo CD releases needs get/list on Secrets in `argocd` only.
# (roles/container.viewer deliberately cannot read Secrets.)
resource "kubernetes_role_v1" "helm_release_reader" {
  metadata {
    name      = "tf-plan-helm-release-reader"
    namespace = module.argocd.namespace
    labels    = { "app.kubernetes.io/managed-by" = "terraform" }
  }

  rule {
    api_groups = [""]
    resources  = ["secrets"]
    verbs      = ["get", "list"]
  }
}

resource "kubernetes_role_binding_v1" "helm_release_reader" {
  metadata {
    name      = "tf-plan-helm-release-reader"
    namespace = module.argocd.namespace
    labels    = { "app.kubernetes.io/managed-by" = "terraform" }
  }

  role_ref {
    api_group = "rbac.authorization.k8s.io"
    kind      = "Role"
    name      = kubernetes_role_v1.helm_release_reader.metadata[0].name
  }

  subject {
    kind      = "User"
    name      = module.github_wif.service_account_email
    api_group = "rbac.authorization.k8s.io"
  }
}
