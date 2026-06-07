variable "vm_names" {
  type = list(string)

  default = [
    "debian-11-1",
    "debian-11-2"
  ]
}

variable "vm_count" {
  type    = number
  default = 2
}

variable "cpu_count" {
  type    = number
  default = 6
}

variable "memory_size" {
  type    = string
  default = "4096 mib"
}

variable "host_interface" {
  type    = string
  default = "VirtualBox Host-Only Ethernet Adapter"
}

variable "box_image" {
  type    = string
  default = "https://app.vagrantup.com/shekeriev/boxes/debian-11/versions/0.2/providers/virtualbox.box"
}

