variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "ami_id" {
  description = "Ubuntu AMI ID; may be overridden for the selected region"
  type        = string
  default     = "ami-0c7217cdde317cfec"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "ssh_cidr" {
  description = "Authorized IPv4 CIDR for SSH"
  type        = string

  validation {
    condition = try(
      can(cidrnetmask(var.ssh_cidr)) &&
      tonumber(split("/", var.ssh_cidr)[1]) > 0,
      false
    )
    error_message = "Provide a restricted IPv4 CIDR for SSH."
  }
}
