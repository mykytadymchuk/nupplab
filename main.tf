terraform {
  required_providers {
    virtualbox = {
      source  = "shekeriev/virtualbox"
      version = "0.0.4"
    }
  }
}

provider "virtualbox" {
  delay      = 60
  mintimeout = 5
}

resource "virtualbox_vm" "vm" {
  count = var.vm_count

  name  = var.vm_names[count.index]
  image = var.box_image

  cpus   = var.cpu_count
  memory = var.memory_size

  network_adapter {
    type           = "hostonly"
    device         = "IntelPro1000MTDesktop"
    host_interface = var.host_interface
  }
}



