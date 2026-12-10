variable "domain_zone" {
  description = "Yandex Cloud zone for domain services"
  type        = string
  default     = "ru-central1-a"
}

variable "analytics_zone" {
  description = "Yandex Cloud zone for analytics services"
  type        = string
  default     = "ru-central1-d"
}

variable "vm_image_id" {
  description = "Ubuntu 22.04 LTS image id"
  type        = string
  default     = "fd806c8slu9j1pa87msc"
}

variable "ssh_key_path" {
  description = "Path to SSH public key"
  type        = string
  default     = "~/.ssh/id_ed25519.pub"
}