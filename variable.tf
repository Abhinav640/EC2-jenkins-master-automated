variable "key_name" {
  type = string
  default = "ssh_key"   # you should use your own key pair name from you ec2
}

variable "instance_type" {
  type = string
  default = "t3.micro"
}

variable "instance_count" {
  type = number
  default = 1
}
