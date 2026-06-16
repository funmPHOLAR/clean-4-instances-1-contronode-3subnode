variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "key_name" {
  description = "AWS key pair name"
  type        = string
  default     = "v2_dynamic_key"
}

variable "ssh_ip" {
  description = "Your public IP for SSH access (x.x.x.x/32)"
  type        = string
}