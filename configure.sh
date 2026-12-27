#!/usr/bin/env bash
# Kullanim: ./configure.sh GITHUB_KULLANICI REPO_ADI
set -euo pipefail
cd "$(dirname "$0")"
[ $# = 2 ] || { echo "Kullanim: $0 owner repo"; exit 1; }
ACC=$(aws sts get-caller-identity --query Account --output text)
echo "github_repo = \"$1/$2\"" > terraform/terraform.tfvars
sed -i "s|REPLACE_REPOSITORY|$ACC.dkr.ecr.eu-north-1.amazonaws.com/sre-lab/app|" chart/orders-api/values-prod.yaml
sed -i "s|REPLACE_REPO_URL|https://github.com/$1/$2.git|" argocd/application.yaml
echo "Tamam."
