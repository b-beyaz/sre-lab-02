#!/usr/bin/env bash
# Repo adresini manifest'lere yazar.
set -euo pipefail
cd "$(dirname "$0")"
URL=$(git remote get-url origin | sed 's|^git@github.com:|https://github.com/|')
sed -i "s|REPLACE_REPO_URL|$URL|" root.yaml apps/appset.yaml
echo "Repo: $URL"
# HPA'nin calisabilmesi icin metrics-server (lab hatasi degil, on kosul)
aws eks create-addon --cluster-name sre-lab --addon-name metrics-server --region eu-north-1 >/dev/null 2>&1 \
  && echo "metrics-server kuruluyor" || echo "metrics-server zaten var ya da eklenemedi: kubectl -n kube-system get deploy metrics-server"
