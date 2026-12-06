variable "cloud_id" {
  description = "Yandex Cloud ID"
  type        = string
}

variable "folder_id" {
  description = "Yandex Cloud Folder ID"
  type        = string
}

variable "zone" {
  description = "Availability zone"
  type        = string
  default     = "ru-central1-a"
}

variable "project_name" {
  description = "Project name"
  type        = string
  default     = "lamp-ha"
}

variable "network_cidr" {
  description = "Public subnet CIDR"
  type        = string
  default     = "192.168.10.0/24"
}

variable "bucket_name" {
  description = "Object Storage PeterP"
  type        = string
}

variable "image_path" {
  description = "Path to image"
  type        = string
  default     = "images/site-image.png"
}

variable "instance_group_name" {
  description = "Name of the LAMP instance group"
  type        = string
  default     = "lamp-ha-instance-group"
}

variable "instance_count" {
  description = "Number of LAMP instances"
  type        = number
  default     = 3
}

variable "instance_platform_id" {
  description = "Yandex Cloud VM platform"
  type        = string
  default     = "standard-v3"
}

variable "instance_cores" {
  description = "Number of CPU cores per instance"
  type        = number
  default     = 2
}

variable "instance_memory" {
  description = "Memory in GB per instance"
  type        = number
  default     = 2
}

variable "instance_disk_size" {
  description = "Boot disk size in GB"
  type        = number
  default     = 10
}
