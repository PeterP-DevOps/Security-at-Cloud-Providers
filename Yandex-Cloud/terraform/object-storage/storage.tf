resource "yandex_iam_service_account_static_access_key" "storage" {
  service_account_id = yandex_iam_service_account.storage.id
  description        = "Static access key for encrypted Object Storage"
}

resource "yandex_storage_bucket" "site" {
  bucket    = var.bucket_name
  folder_id = var.folder_id

  access_key = yandex_iam_service_account_static_access_key.storage.access_key
  secret_key = yandex_iam_service_account_static_access_key.storage.secret_key

  server_side_encryption_configuration {
    rule {
      apply_server_side_encryption_by_default {
        kms_master_key_id = yandex_kms_symmetric_key.storage.id
        sse_algorithm     = "aws:kms"
      }
    }
  }

  depends_on = [
    yandex_resourcemanager_folder_iam_member.storage_editor,
    yandex_kms_symmetric_key_iam_member.storage
  ]
}

resource "yandex_storage_object" "image" {
  access_key = yandex_iam_service_account_static_access_key.storage.access_key
  secret_key = yandex_iam_service_account_static_access_key.storage.secret_key

  bucket       = yandex_storage_bucket.site.bucket
  key          = "images/site-image.png"
  source       = "${path.module}/../images/site-image.png"
  content_type = "image/png"

  depends_on = [
    yandex_storage_bucket.site
  ]
}
