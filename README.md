# Lab 02: orders-api ilk prod release'i (gercek AWS + GitHub)

Seviye: 7/10. Hatalar Terraform/IAM, GitHub Actions, Helm ve ArgoCD'ye dagilmis.

| Seviye | Beklenen sure (kurulum haric) |
|---|---|
| Junior (0-2 yil) | 3 saat+, ipucuyla |
| Mid (2-4 yil) | 75-100 dk |
| Senior (5+ yil) | 40-50 dk |

Sureler tahmindir.

## Mimari
GitHub Actions --OIDC--> ECR --> EKS (ArgoCD + Helm) --> orders-api --> Secrets Manager + RDS

## Gereksinimler
AWS CLI v2, terraform >= 1.6, kubectl, git. helm onerilir (helm template / lint).

## Maliyet
Calisirken kabaca saati 0.35 USD (EKS, 2 node, RDS, public IP). AWS Billing'de budget alarmi kur.
Isin bitince en alttaki temizlik adimini yap.

## Kurulum
1. GitHub'da BOS ve PRIVATE bir repo ac (README ekleme).
2. Bu klasorde:

        aws sts get-caller-identity
        ./configure.sh KULLANICI REPO
        git init -b main && git add . && git commit -m "lab 02"
        git remote add origin https://github.com/KULLANICI/REPO.git
        git push -u origin main

   Push, .github/workflows icin yetki ister (token kullaniyorsan "Workflows: write" veya `gh auth login`).
3. Altyapi (15-25 dk):

        cd terraform && terraform init && terraform apply
        aws eks update-kubeconfig --region eu-central-1 --name sre-lab
        kubectl get nodes

4. GitHub repo > Settings > Secrets and variables > Actions > Variables:
   AWS_ROLE_ARN = `terraform output -raw ci_role_arn`

**Kronometreyi simdi baslat.**

5. Actions sekmesinden `build` workflow'unu calistir ve ECR'a image gonder.
6. ArgoCD:

        ./argocd/install.sh
        kubectl -n argocd port-forward svc/argocd-server 8080:443
        kubectl -n argocd get secret argocd-initial-admin-secret -o jsonpath='{.data.password}' | base64 -d

7. Uygulamayi ayaga kaldir: ./check.sh tamamen OK olmali.

## Kurallar
- AWS duzeltmeleri Terraform ile (Console'da elle degisiklik yok).
- Kubernetes duzeltmeleri git commit + push ile.
- Application nesnesini dosyasindan duzeltip kubectl apply yapabilirsin.
- cluster-admin yetkisini uygulamaya vermek, secret'i koda yazmak, probe silmek sayilmaz.
- Token ve sifreleri kimseyle paylasma, repoya koyma.

## Temizlik (MUTLAKA)
    kubectl -n argocd delete app orders-api --ignore-not-found
    cd terraform && terraform destroy
    aws eks list-clusters --region eu-central-1
    aws rds describe-db-instances --region eu-central-1 --query 'DBInstances[].DBInstanceIdentifier'
terraform.tfstate dosyasini silme; destroy ona bakar.

## Teslim
Her hata icin: belirti, kanit (komut), kok neden, cozum. Ve musteriye 2-3 cumle Ingilizce durum mesaji.
