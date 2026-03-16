# 1. Le decimos a Terraform qué "plugins" necesita descargar
terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0.1"
    }
  }
}

# 2. Configuramos el proveedor (aquí usaría tu Docker local por defecto)
provider "docker" {}

# 3. Descargamos la imagen de Nginx
resource "docker_image" "nginx" {
  name         = "nginx:latest"
  keep_locally = false
}

# 4. Creamos el contenedor usando esa imagen
resource "docker_container" "nginx_tf" {
  image = docker_image.nginx.image_id
  name  = "servidor_web_terraform"
  ports {
    internal = 80
    external = 8081 # Usamos el 8081 para no chocar con el de antes
  }
}
