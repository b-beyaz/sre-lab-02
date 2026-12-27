output "kubeconfig_komutu" {
  value = "aws eks update-kubeconfig --region ${var.region} --name ${aws_eks_cluster.lab.name}"
}
output "ci_role_arn" {
  value = aws_iam_role.ci.arn
}
output "ecr_url" {
  value = aws_ecr_repository.app.repository_url
}
