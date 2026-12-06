
# Сервисный аккаунт для управления Instance Group
resource "yandex_iam_service_account" "instance_group" {
  name        = "${var.project_name}-peter-ig-sa"
  description = "Service account for Peter's LAMP instance group"
}

# Разрешаем управление виртуальными машинами
resource "yandex_resourcemanager_folder_iam_member" "compute_editor" {
  folder_id = var.folder_id
  role      = "compute.editor"
  member    = "serviceAccount:${yandex_iam_service_account.instance_group.id}"
}

# Разрешаем интеграцию с Network Load Balancer
resource "yandex_resourcemanager_folder_iam_member" "load_balancer_editor" {
  folder_id = var.folder_id
  role      = "load-balancer.editor"
  member    = "serviceAccount:${yandex_iam_service_account.instance_group.id}"
}

# Группа из трех LAMP-серверов
resource "yandex_compute_instance_group" "lamp" {
  name               = var.instance_group_name
  folder_id          = var.folder_id
  service_account_id = yandex_iam_service_account.instance_group.id

  description = "Peter's LAMP high-availability instance group"

  instance_template {
    name        = "${var.project_name}-web-{instance.index}"
    hostname    = "${var.project_name}-web-{instance.index}"
    platform_id = var.instance_platform_id

    resources {
      cores         = var.instance_cores
      memory        = var.instance_memory
      core_fraction = 20
    }

    boot_disk {
      mode = "READ_WRITE"

      initialize_params {
        image_id = "fd827b91d99psvq5fjit"
        size     = var.instance_disk_size
        type     = "network-hdd"
      }
    }

    network_interface {
      network_id = yandex_vpc_network.main.id
      subnet_ids = [yandex_vpc_subnet.public.id]
      nat        = false
    }

    metadata = {
      user-data = file("${path.module}/user-data.yaml")
    }
  }

  scale_policy {
    fixed_scale {
      size = var.instance_count
    }
  }

  allocation_policy {
    zones = [var.zone]
  }

  deploy_policy {
    max_unavailable  = 1
    max_creating     = 3
    max_expansion    = 0
    max_deleting     = 1
    startup_duration = 180
  }

  # Проверка работоспособности HTTP на самих ВМ
  health_check {
    interval            = 10
    timeout             = 3
    healthy_threshold   = 2
    unhealthy_threshold = 3

    http_options {
      port = 80
      path = "/"
    }
  }

  # Автоматическое создание Target Group
  # для последующего подключения Network Load Balancer
  load_balancer {
    target_group_name        = "${var.project_name}-target-group"
    target_group_description = "Target group for Peter's LAMP servers"
  }

  depends_on = [
    yandex_resourcemanager_folder_iam_member.compute_editor,
    yandex_resourcemanager_folder_iam_member.load_balancer_editor
  ]
}
