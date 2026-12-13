output "namespace" {
  description = "Argo CD namespace."
  value       = helm_release.argocd.namespace
}

output "chart_version" {
  description = "Installed argo-cd chart version."
  value       = helm_release.argocd.version
}

output "ui_command" {
  description = "How to open the Argo CD UI."
  value       = "kubectl port-forward svc/argocd-server -n ${helm_release.argocd.namespace} 8080:443  ->  https://localhost:8080"
}

output "initial_password_command" {
  description = "Read the generated admin password (then change it and delete the secret)."
  value       = "kubectl -n ${helm_release.argocd.namespace} get secret argocd-initial-admin-secret -o jsonpath=\"{.data.password}\" | base64 -d; echo"
}
