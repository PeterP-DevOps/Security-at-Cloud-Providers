resource "yandex_iam_service_account" "storage" {
  name        = "${var.project_name}-storage-sa"
  description = "Service account for Peter LAMP project"
}

resource "yandex_resourcemanager_folder_iam_member" "storage_editor" {
  folder_id = var.folder_id
  role      = "storage.editor"
  member    = "serviceAccount:${yandex_iam_service_account.storage.id}"
}

resource "yandex_iam_service_account_static_access_key" "storage" {
  service_account_id = yandex_iam_service_account.storage.id
  description        = "Static access key for LAMP Object Storage"
}

resource "yandex_storage_bucket" "site" {
  bucket    = var.bucket_name
  folder_id = var.folder_id

  anonymous_access_flags {
    read = true
    list = false
  }
}

resource "yandex_storage_object" "image" {
  access_key = yandex_iam_service_account_static_access_key.storage.access_key
  secret_key = yandex_iam_service_account_static_access_key.storage.secret_key

  bucket       = yandex_storage_bucket.site.bucket
  key          = "images/site-image.png"
  source       = var.image_path
  content_type = "image/png"

  depends_on = [
    yandex_resourcemanager_folder_iam_member.storage_editor
  ]
}
