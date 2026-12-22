terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {}

variable "host_port" {
  type    = number
  default = 8086
}

resource "docker_volume" "finpay" {
  name = "finpay-vol-240529"
}

resource "docker_image" "nginx" {
  name         = "nginx:alpine"
  keep_locally = true
}

resource "docker_container" "finpay" {
  name    = "finpay-service-240529"
  image   = docker_image.nginx.image_id
  restart = "unless-stopped"

  ports {
    internal = 80
    external = var.host_port
  }

  volumes {
    volume_name    = docker_volume.finpay.name
    container_path = "/data"
  }
}

output "service_url" {
  value = "http://localhost:${var.host_port}"
}
