variable "instance_type" {
  description = "The EC2 instance type for the environment."
  type        = string
  default     = "t2.nano"
}

variable "environment_tag" {
  description = "A tag to identify the environment (dev, staging, or prod)."
  type        = string
}
