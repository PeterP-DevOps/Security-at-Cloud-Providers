resource "yandex_kms_symmetric_key" "storage" {
  name                = "${var.project_name}-storage-key"
  description         = "KMS key for Object Storage server-side encryption"
  default_algorithm   = "AES_256"
  deletion_protection = true
}

resource "yandex_iam_service_account" "storage" {
  name        = "${var.project_name}-storage-sa"
  description = "Service account for encrypted Object Storage"
}

resource "yandex_resourcemanager_folder_iam_member" "storage_editor" {
  folder_id = var.folder_id
  role      = "storage.editor"
  member    = "serviceAccount:${yandex_iam_service_account.storage.id}"
}

resource "yandex_kms_symmetric_key_iam_member" "storage" {
  symmetric_key_id = yandex_kms_symmetric_key.storage.id
  role             = "kms.keys.encrypterDecrypter"
  member           = "serviceAccount:${yandex_iam_service_account.storage.id}"
}
