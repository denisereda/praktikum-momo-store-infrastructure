output "network_id" {
  description = "Идентификатор сети"
  value = yandex_vpc_network.network.id
}

output "network_subnet_id" {
  description = "Идентификатор подсети"
  value = yandex_vpc_subnet.subnet.id
}