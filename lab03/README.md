# Lab 03: ArgoCD - dev ve prod release'i

Seviye: 8/10. Mimari: app-of-apps -> AppProject + ApplicationSet -> Helm chart (dev, prod)

| Seviye | Beklenen sure |
|---|---|
| Junior (0-2 yil) | 3 saat+, ipucuyla |
| Mid (2-4 yil) | 75-100 dk |
| Senior (5+ yil) | 35-45 dk |

## Baslat (repo kok dizininde)
    ./lab03/setup.sh
    git add lab03 && git commit -m "lab 03" && git push
    kubectl apply -f lab03/root.yaml

## Gorev 1: ./lab03/check.sh tamamen OK
- AWS/Terraform degisikligi gerekmez.
- Duzeltmeler Git uzerinden. (root.yaml Git'ten okunmaz.)
- `default` project'e tasimak, HPA veya migration job'ini silmek, selfHeal kapatmak sayilmaz.

## Gorev 2: operasyon senaryolari (hepsi prod'da)
1. Bozuk bir release cikar (olmayan image tag). ArgoCD ve pod'lar ne gosteriyor? Eski surum trafik aliyor mu?
2. ArgoCD arayuzunden Rollback dene. Ne oluyor, neden?
3. Kalici rollback'i yap.
4. `kubectl` ile web Service'ini sil. Ne oluyor?
5. Git'ten bir kaynak kaldirildiginda ne oldugunu goster ve `prune` ayarini acikla.
6. Sync wave kullanarak iki kaynagin sirasini belirle ve kanitla.

## Temizlik
    kubectl delete -f lab03/root.yaml
    kubectl -n argocd delete applicationset lab03
    kubectl delete ns lab03-dev lab03-prod
    kubectl -n argocd delete appproject lab03
Sonra cluster'i kapat: cd terraform && terraform destroy
