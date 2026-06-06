terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0.2"
    }
  }
}

provider "docker" {}

resource "docker_image" "apache" {
  name = "apache-alpine"
}

resource "docker_container" "apache_container" {
  name  = "apache-server"
  image = docker_image.apache.image_id

  ports {
    internal = 80
    external = 80
  }
}