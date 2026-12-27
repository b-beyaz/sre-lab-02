variable "region" {
  default = "eu-central-1"
}
variable "instance_type" {
  default = "c7i-flex.large"
}
variable "github_repo" {
  type        = string
  description = "owner/repo"
}
variable "create_oidc_provider" {
  description = "Hesapta GitHub OIDC provider zaten varsa false yap"
  default     = true
}
