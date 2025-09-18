# ----------------Общие переменные----------------
variable "yc_token" {
  description = "Токен для провайдера YC"
  type        = string
  # default     = "y0__xDsobzIBRjB3RMgmvadrhSO4Fx23y2p2EA6PYEya3zi3eBHpg"
}

variable "yc_app_namespace" {
  description = "Имя неймспейса приложения"
  type        = string
  default     = "momo-store"
}

# variable "yc_region" {
#   description = "Регион"
#   type        = string
#   default     = "ru-central1"
# }

variable "yc_zone" {
  description = "Зона доступности"
  type        = string
  default     = "ru-central1-a"
}

variable "yc_cloud_id" {
  description = "Идентификатор облака"
  type        = string
  default     = "b1g2hu0i29l6mmkrjdim"
}

variable "yc_folder_id" {
  description = "Идентификатор фолдера"
  type        = string
  default     = "b1g6g0fo7u66ct8472mv"
}

variable "yc_platform_id" {
  description = "Идентификатор платформы для всех вычислительных ресурсов"
  type        = string
  default     = "standard-v3"
}

# variable "yc_vm_ssh_key" {
#   description = "Публичная часть ключа для виртуальных машин"
#   type        = string
#   default     = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQDrO6JdvUFVcmzLXz66X6m0L6AsuBsZ9IFBYwFBRO73poXZ6/PyNme9I1imsdtOEWXfv9q62N1Mp4vZ+5lQJtdfG7pcSfkhenrb++aBz/LyVxlrCpsoRZJEkn/1ZvznzsYPEGWyowThgAooRPcf2jRgyto8pfvpEM2PhQeSYjSn7fL07XwGpwACo5E7Q7gWqN9tXx1O1Q4nzF5NJmIG3WkyEyCu4PZBvj+DFGwnoBWs3pCHxQXE4Ds8LBfBcPBjgZLDYFoV/3WzuhLhH9nqaE2EvLB+yS0Gq5oyqHj0H62LFnmIY+4CtU/xX7OeVcyvUAnceKi4qKKjLRAiYm9JKWTD Ключ для подключения серверу Vault"
# }

# ----------------Переменные сетей и подсетей----------------
variable "network_name" {
  description = "Наименование сети для всех вычислительных реусурсов"
  type        = string
  default     = "default"
}

variable "network_id" {
  description = "Идентификатор сети"
  type        = string
  default     = "enps73nelgl4b25pa60j"
}

variable "network_subnet_id" {
  description = "Идентификатор подсети"
  type        = string
  default     = "e9bkj5rgn6ek27v3d9sl"
}

# ----------------Переменные кластера k8s----------------
variable "k8s_version" {
  description = "Версия k8s"
  type        = string
  default     = "1.30"
}

# # ----------------Переменные сервера Vault----------------
# variable "vault_image_id" {
#   description = "Идентификатор базового образа VM"
#   type        = string
#   default     = "fd8r7gcspbdcegia6q3m"
# }