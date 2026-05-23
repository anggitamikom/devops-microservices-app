terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0.1"
    }
  }
}

provider "docker" {}

resource "docker_image" "nginx_staging" {
  name         = "nginx:alpine"
  keep_locally = false
}

resource "docker_container" "staging_server" {
  image = docker_image.nginx_staging.image_id
  name  = "staging_environment_server"
  ports {
    internal = 80
    external = 8080
  }
}