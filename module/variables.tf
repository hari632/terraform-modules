variable "ami" {
  type = string
}

variable "instance_type" {
  type = string
}

variable "vpc_cidr" {
  type = string
}

variable "subnet_cidr" {
  type = string
}

variable "availability_zone" {
  type = string
}

variable "size" {
  type = number
}

variable "volume_type" {
  type = string
}

variable "device_name" {
  type = string
}

variable "key_name" {
  type = string
}

variable "environment" {
  type = string
}