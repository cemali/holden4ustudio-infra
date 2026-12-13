# Installs Argo CD with the official Helm chart, then (in a second release)
# the Argo CD Applications it should manage. Cloud-neutral: works on GKE,
# EKS or AKS; the caller configures the helm provider for its cluster.
#
# Bootstrap pattern: Terraform installs Argo CD once; after that, apps are
# deployed by Argo CD from Git. Re-running apply is a no-op unless the chart
# version or values change.

resource "helm_release" "argocd" {
  name             = "argocd"
  repository       = "https://argoproj.github.io/argo-helm"
  chart            = "argo-cd"
  version          = var.chart_version
  namespace        = var.namespace
  create_namespace = true

  # Wait until all Argo CD pods are ready before installing Applications.
  wait    = true
  timeout = 900

  max_history = 5

  values = concat([yamlencode(local.base_values)], var.extra_values)
}

# Applications are a separate release because their CRD (Application) is
# installed by the first release.
resource "helm_release" "apps" {
  count = length(var.applications) > 0 ? 1 : 0

  name       = "argocd-apps"
  repository = "https://argoproj.github.io/argo-helm"
  chart      = "argocd-apps"
  version    = var.apps_chart_version
  namespace  = var.namespace

  values = [yamlencode({ applications = var.applications })]

  depends_on = [helm_release.argocd]
}

locals {
  base_values = {
    # Dex (SSO) and notifications aren't used yet; turning them off saves two
    # always-on pods (Autopilot bills per pod).
    dex = {
      enabled = var.enable_dex
    }
    notifications = {
      enabled = var.enable_notifications
    }
    configs = {
      params = {
        # Keep TLS on the Argo CD server; reach it with kubectl port-forward.
        "server.insecure" = false
      }
    }
  }
}
