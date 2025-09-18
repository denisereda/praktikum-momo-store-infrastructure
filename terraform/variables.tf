# ----------------Общие переменные----------------
variable "yc_token" {
  description = "Токен для провайдера YC"
  type        = string
}

variable "yc_app_namespace" {
  description = "Имя неймспейса приложения"
  type        = string
  default     = "momo-store"
}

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