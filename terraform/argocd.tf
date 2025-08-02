resource "kubernetes_namespace" "argocd" {
  metadata {
    name = var.namespace
  }
}

resource "helm_release" "argocd" {
  name       = "argocd"
  namespace  = kubernetes_namespace.argocd.metadata[0].name
  repository = "https://argoproj.github.io/argo-helm"
  chart      = "argo-cd"
  version    = "5.46.5" # or latest compatible version

  create_namespace = false

  # Disable DEX server to avoid image pull issues
  set {
    name  = "dex.enabled"
    value = "false"
  }

  # Configure server to not use DEX
  set {
    name  = "server.config.url"
    value = "https://argocd.local"
  }
}

