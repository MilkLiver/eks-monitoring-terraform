provider "helm" {
  kubernetes = {
    config_path = "~/.kube/config"
  }
}

resource "helm_release" "prometheus" {
  name       = var.chart_deploy_name
  repository = "https://prometheus-community.github.io/helm-charts"
  chart      = "kube-prometheus-stack"
  namespace  = var.namespace
  version    = var.chart_version

  values = [
    yamlencode({
      prometheus = {
        prometheusSpec = {
          retention = "7d"
        }
        service = {
          type = "ClusterIP"
        }
        # ingress = {
        #   enabled          = false
        #   ingressClassName = "alb"
        #   hosts            = []
        #   paths            = ["/"]
        #   annotations = {
        #     "alb.ingress.kubernetes.io/scheme"      = "internet-facing"
        #     "alb.ingress.kubernetes.io/target-type" = "ip"
        #   }
        # }
      }
      grafana = {
        enabled       = true
        adminPassword = "Meow#666"
        service = {
          type = "ClusterIP"
        }
        ingress = {
          enabled          = true
          ingressClassName = "alb"
          hosts            = []
          path             = "/"
          annotations = {
            "alb.ingress.kubernetes.io/scheme"           = "internet-facing"
            "alb.ingress.kubernetes.io/target-type"      = "ip"
            "alb.ingress.kubernetes.io/healthcheck-path" = "/api/health"
          }
        }
        persistence = {
          enabled = false
        }
        kube-state-metrics = {
          enabled = false
        }
        nodeSelector = {
          "type" = "infra"
        }
        tolerations : [
          {
            key      = "infra"
            operator = "Equal"
            value    = "true"
            effect   = "NoSchedule"
          }
        ]
      }
      alertmanager = {
        enabled = false
      }
    })
  ]
}
