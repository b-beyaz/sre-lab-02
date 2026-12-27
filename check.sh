#!/usr/bin/env bash
fail=0
t() { if eval "$2" >/dev/null 2>&1; then echo "OK    $1"; else echo "FAIL  $1"; fail=1; fi; }
t "ArgoCD Synced"  '[ "$(kubectl -n argocd get app orders-api -o jsonpath={.status.sync.status})" = Synced ]'
t "ArgoCD Healthy" '[ "$(kubectl -n argocd get app orders-api -o jsonpath={.status.health.status})" = Healthy ]'
t "2 pod hazir"    '[ "$(kubectl -n shop get deploy orders-api -o jsonpath={.status.readyReplicas})" = 2 ]'
t "Service uzerinden /ready" 'kubectl -n shop run curl-$RANDOM --image=curlimages/curl --restart=Never -i --rm --command -- curl -sf -m 15 http://orders-api/ready'
[ $fail = 0 ] && echo "Release basarili." || echo "Henuz bitmedi."
exit $fail
