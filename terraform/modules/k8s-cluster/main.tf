# ----------------Локальные переменные----------------
locals {
  sa_name = format("%s-%s", var.yc_app_namespace, "k8s-sa")
  sg_name = format("%s-%s", var.yc_app_namespace, "k8s-sg")
  cluster_name = format("%s-%s", var.yc_app_namespace, "k8s-cluster")
  node_group_name = format("%s-%s", var.yc_app_namespace, "node-group")
  kms_key_name = format("%s-%s", var.yc_app_namespace, "k8s-key")  
}

# ----------------Сервисный аккаунт для кластера k8s----------------
resource "yandex_iam_service_account" "k8s-sa" {
  name        = local.sa_name
}

resource "yandex_iam_service_account_key" "k8s-sa-key" {
  service_account_id = yandex_iam_service_account.k8s-sa.id
  key_algorithm      = "RSA_2048"
}

resource "yandex_resourcemanager_folder_iam_member" "k8s-editor" {
  folder_id = var.yc_folder_id
  role      = "editor"
  member    = "serviceAccount:${yandex_iam_service_account.k8s-sa.id}"
}

# resource "yandex_resourcemanager_folder_iam_member" "k8s-admin" {
#   folder_id = var.yc_folder_id
#   role      = "admin"
#   member    = "serviceAccount:${yandex_iam_service_account.k8s-sa.id}"
# }

# resource "yandex_resourcemanager_folder_iam_member" "vpc-user" {
#   folder_id = var.yc_folder_id
#   role      = "vpc.user"
#   member    = "serviceAccount:${yandex_iam_service_account.k8s-sa.id}"
# }

# ----------------Группы безопасности для кластера k8s----------------
resource "yandex_vpc_security_group" "k8s-sg" {
  name        = local.sg_name
  network_id  = var.network_id

  ingress {
    protocol       = "TCP"
    port           = 6443
    description    = "Kubernetes API"
    v4_cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    protocol       = "TCP"
    port           = 443
    description    = "HTTPS"
    v4_cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    protocol       = "TCP"
    port           = 80
    description    = "HTTP"
    v4_cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    protocol       = "TCP"
    port           = 22
    description    = "SSH"
    v4_cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    protocol       = "ANY"
    description    = "Outbound traffic"
    v4_cidr_blocks = ["0.0.0.0/0"]
  }
}

# ----------------Ключ KMS----------------
resource "yandex_kms_symmetric_key" "k8s-key" {
  name              = local.kms_key_name
  default_algorithm = "AES_128"
  rotation_period   = "8760h" # 1 год
}

# ----------------Кластер k8s----------------
resource "yandex_kubernetes_cluster" "k8s-cluster" {
  name        = local.cluster_name
  network_id  = var.network_id

  master {
    zonal {
      zone      = var.yc_zone
      subnet_id = var.network_subnet_id
    }

    public_ip          = true
    security_group_ids = [yandex_vpc_security_group.k8s-sg.id]

    # Средние параметры надежности и производительности
    maintenance_policy {
      auto_upgrade = true
      
      maintenance_window {
        day        = "saturday"
        start_time = "23:00"
        duration   = "3h"
      }
    }
  }

  # Единый сервисный аккаунт для мастер и воркер нод
  service_account_id      = yandex_iam_service_account.k8s-sa.id
  node_service_account_id = yandex_iam_service_account.k8s-sa.id

  release_channel = "REGULAR" # Стабильный канал обновлений
  # network_policy_provider = "CALICO"
  
  kms_provider {
    key_id = yandex_kms_symmetric_key.k8s-key.id
  }

  # DNS имя согласно организации/директории
  cluster_ipv4_range = "10.112.0.0/16"
  service_ipv4_range = "10.96.0.0/16"
}

resource "yandex_kubernetes_node_group" "nodes" {
  cluster_id = yandex_kubernetes_cluster.k8s-cluster.id
  name       = local.node_group_name
  
  instance_template {
    platform_id = var.yc_platform_id

    network_interface {
      nat                = true
      subnet_ids         = [var.network_subnet_id]
      security_group_ids = [yandex_vpc_security_group.k8s-sg.id]
    }

    resources {
      memory = 4 # GB - минимально разумное для учебных задач
      cores  = 2 # vCPU - достаточно для обучения
    }

    boot_disk {
      type = "network-ssd" # Более быстрый для обучения
      size = 30 # GB - достаточно для системы и приложений
    }

    scheduling_policy {
      preemptible = true # Экономия средств для учебного кластера
    }

    container_runtime {
      type = "containerd"
    }
  }

  scale_policy {
    fixed_scale {
      size = 1 # Одна нода для учебных задач
    }
  }

  allocation_policy {
    location {
      zone = var.yc_zone
    }
  }

  maintenance_policy {
    auto_upgrade = true
    auto_repair  = true
    
    maintenance_window {
      day        = "sunday"
      start_time = "02:00"
      duration   = "3h"
    }
  }
}