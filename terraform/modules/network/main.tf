# ----------------Локальные переменные----------------
locals {
  network_name = format("%s-%s", var.yc_app_namespace, "network")
  subdne_name = format("%s-%s", var.yc_app_namespace, "subnet")
}

resource "yandex_vpc_network" "network" {
  name        = local.network_name
}

resource "yandex_vpc_subnet" "subnet" {
  name           = local.subdne_name
  zone           = var.yc_zone
  network_id     = yandex_vpc_network.network.id
  v4_cidr_blocks = ["192.168.10.0/24"]
}