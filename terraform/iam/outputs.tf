output "sa_id" {
  value = yandex_iam_service_account.sa-bucket-k8s.id
  description = "Svc for k8s ID"
}
output "sa-k8s-clusters-agent" {
  value = yandex_resourcemanager_folder_iam_member.k8s-clusters-agent
  description = "Role k8s-clusters-agent"
}
output "sa-vpc-public-admin" {
  value = yandex_resourcemanager_folder_iam_member.vpc-public-admin
  description = "Role vpc-public-admin"
}
output "sa-images-puller" {
  value = yandex_resourcemanager_folder_iam_member.images-puller
  description = "Role images-puller"
}
output "sa-encrypterDecrypter" {
  value = yandex_resourcemanager_folder_iam_member.encrypterDecrypter
  description = "Role encrypterDecrypter"
}
output "kms-key-id" {
  value = yandex_kms_symmetric_key.kms-key.id
  description = "KMS key info"
}