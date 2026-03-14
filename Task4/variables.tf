variable "cloud_id" {
  type = string
}

variable "folder_id" {
  type = string
}

variable "zone" {
  default = "ru-central1-a"
}

variable "ssh_public_key" {
  type = string
}

variable "cores" {
    type = number
    }

variable "memory" {
    type = number
    }

variable "disk_size" {
    type = number
    }

variable "subnet" {
    type = list
    }

variable "image_family" {
    type = string
    }

variable "ssh_key_prefix" {
    type = string
    }