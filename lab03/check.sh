#!/usr/bin/env bash
fail=0
t() { if eval "$2" >/dev/null 2>&1; then echo "OK    $1"; else echo "FAIL  $1"; fail=1; fi; }
st() { kubectl -n argocd get app "$1" -o jsonpath='{.status.sync.status}/{.status.health.status}'; }
for a in lab03-root lab03-dev lab03-prod; do t "$a Synced/Healthy" "[ \"\$(st $a)\" = Synced/Healthy ]"; done
t "prod en az 3 pod" '[ "$(kubectl -n lab03-prod get deploy web -o jsonpath={.status.readyReplicas})" -ge 3 ]'
t "prod replica kararli (60 sn)" 'for i in $(seq 1 12); do [ "$(kubectl -n lab03-prod get deploy web -o jsonpath={.spec.replicas})" -ge 3 ] && [ "$(st lab03-prod)" = Synced/Healthy ] || exit 1; sleep 5; done'
exit $fail
