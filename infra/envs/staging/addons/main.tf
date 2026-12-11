terraform {
  required_version = ">= 1.10"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    helm = {
      source  = "hashicorp/helm"
      version = "~> 2.15"
    }
  }
  backend "s3" {
    key          = "envs/staging/addons/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}

provider "aws" {
  region = var.region
}

# Read the cluster through data sources (separate state from the cluster stack)
data "aws_eks_cluster" "this" {
  name = "platform-${var.env}"
}

data "aws_eks_cluster_auth" "this" {
  name = data.aws_eks_cluster.this.name
}

provider "helm" {
  kubernetes {
    host                   = data.aws_eks_cluster.this.endpoint
    cluster_ca_certificate = base64decode(data.aws_eks_cluster.this.certificate_authority[0].data)
    token                  = data.aws_eks_cluster_auth.this.token
  }
}

locals {
  releases = {
    metrics-server = {
      repo = "https://kubernetes-sigs.github.io/metrics-server/", chart = "metrics-server", version = "3.12.2", ns = "kube-system"
    }
    ingress-nginx = {
      repo = "https://kubernetes.github.io/ingress-nginx", chart = "ingress-nginx", version = "4.11.3", ns = "ingress-nginx"
    }
    cert-manager = {
      repo = "https://charts.jetstack.io", chart = "cert-manager", version = "v1.16.1", ns = "cert-manager"
    }
    external-secrets = {
      repo = "https://charts.external-secrets.io", chart = "external-secrets", version = "0.10.5", ns = "external-secrets"
    }
    kyverno = {
      repo = "https://kyverno.github.io/kyverno/", chart = "kyverno", version = "3.3.1", ns = "kyverno"
    }
    kube-prometheus-stack = {
      repo = "https://prometheus-community.github.io/helm-charts", chart = "kube-prometheus-stack", version = "65.1.1", ns = "monitoring"
    }
  }
}

resource "helm_release" "addon" {
  for_each         = local.releases
  name             = each.key
  repository       = each.value.repo
  chart            = each.value.chart
  version          = each.value.version
  namespace        = each.value.ns
  create_namespace = true
  atomic           = true
  timeout          = 600
  values           = each.key == "cert-manager" ? [yamlencode({ crds = { enabled = true } })] : []
}
