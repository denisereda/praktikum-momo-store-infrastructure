locals {
  sa_name = format("%s-%s", var.yc_app_namespace, "loki-sa")
  storage_name = format("%s-%s-%s", "denisereda", var.yc_app_namespace, "loki") # <- Тут необходимо уникальное имя, поэтому использован уникальный префикс
}

resource "yandex_iam_service_account" "loki-sa" {
  name        = local.sa_name
}

resource "yandex_resourcemanager_folder_iam_member" "loki-sa-role" {
  folder_id = var.yc_folder_id
  role      = "storage.editor"
  member    = "serviceAccount:${yandex_iam_service_account.loki-sa.id}"
}

resource "yandex_storage_bucket" "loki-bucket" {
  bucket     = local.storage_name
  max_size   = 1073741824
}