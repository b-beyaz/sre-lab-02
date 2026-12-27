#!/usr/bin/env bash
# ArgoCD kurar, private repo erisimini tanimlar, uygulamayi olusturur.
set -euo pipefail
cd "$(dirname "$0")"
kubectl get ns argocd >/dev/null 2>&1 || kubectl create namespace argocd
kubectl apply -n argocd --server-side --force-conflicts \
  -f https://raw.githubusercontent.com/argoproj/argo-cd/stable/manifests/install.yaml
kubectl -n argocd rollout status deploy/argocd-repo-server --timeout=600s
URL=$(sed -n 's/.*repoURL: //p' application.yaml)
read -rp "GitHub kullanici adi: " GH_USER
read -rsp "GitHub token (sadece bu repo, Contents: Read): " GH_TOKEN; echo
kubectl apply -f - <<YAML
apiVersion: v1
kind: Secret
metadata:
  name: lab-repo
  namespace: argocd
  labels:
    argocd.argoproj.io/secret-type: repository
stringData:
  type: git
  url: "$URL"
  username: "$GH_USER"
  password: "$GH_TOKEN"
YAML
kubectl apply -f application.yaml
