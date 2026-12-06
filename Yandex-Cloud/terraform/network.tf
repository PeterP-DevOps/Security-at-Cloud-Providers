resource "yandex_vpc_network" "main" {
  name        = "${var.project_name}-network"
  description = "Network for LAMP instance group"
}

resource "yandex_vpc_subnet" "public" {
  name           = "${var.project_name}-public-subnet"
  description    = "Public subnet for LAMP instance group"
  zone           = var.zone
  network_id     = yandex_vpc_network.main.id
  v4_cidr_blocks = [var.network_cidr]
}
