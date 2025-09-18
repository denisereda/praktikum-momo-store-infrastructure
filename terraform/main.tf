module "network" {
  source = "./modules/network"

  yc_app_namespace = var.yc_app_namespace
  yc_zone          = var.yc_zone
}

module "k8s_cluster" {
  source = "./modules/k8s-cluster"

  yc_app_namespace  = var.yc_app_namespace
  yc_zone           = var.yc_zone
  yc_cloud_id       = var.yc_cloud_id
  yc_folder_id      = var.yc_folder_id
  yc_platform_id    = var.yc_platform_id
  network_id        = module.network.network_id
  network_subnet_id = module.network.network_subnet_id
}

module "loki" {
  source = "./modules/loki"

  yc_app_namespace = var.yc_app_namespace
  yc_folder_id     = var.yc_folder_id
}