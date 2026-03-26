variable "namespace" {
  description = "The namespace for the Helm release"
  type        = string
  default     = "kube-system"
}
variable "chart_version" {
  description = "The version of the Grafana Helm chart to deploy"
  type        = string
  default     = "82.14.1"
}
variable "chart_deploy_name" {
  description = "The name of the Helm release"
  type        = string
  default     = "prometheus"
}
