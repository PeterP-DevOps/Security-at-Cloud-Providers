output "network_id" {
  description = "VPC network ID"
  value       = yandex_vpc_network.main.id
}

output "public_subnet_id" {
  description = "Public subnet ID"
  value       = yandex_vpc_subnet.public.id
}

output "public_subnet_cidr" {
  description = "Public subnet CIDR"
  value       = var.network_cidr
}

output "bucket_name" {
  description = "Object Storage bucket name"
  value       = yandex_storage_bucket.site.bucket
}

output "image_url" {
  description = "Public image URL"
  value       = "https://${var.bucket_name}.storage.yandexcloud.net/images/site-image.png"
}

output "storage_service_account_id" {
  description = "Storage service account ID"
  value       = yandex_iam_service_account.storage.id
}
