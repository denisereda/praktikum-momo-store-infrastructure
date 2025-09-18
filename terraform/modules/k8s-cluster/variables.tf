variable "yc_app_namespace" {
  description = "Имя неймспейса приложения"
  type        = string
}

variable "yc_zone" {
  description = "Зона доступности"
  type        = string
}

variable "yc_cloud_id" {
  description = "Идентификатор облака"
  type        = string
}

variable "yc_folder_id" {
  description = "Идентификатор фолдера"
  type        = string
}

variable "yc_platform_id" {
  description = "Идентификатор платформы для всех вычислительных ресурсов"
  type        = string
}

variable "network_id" {
  description = "Идентификатор сети"
  type = string
}

variable "network_subnet_id" {
  description = "Идентификатор подсети"
  type = string
}