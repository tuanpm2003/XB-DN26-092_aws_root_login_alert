variable "aws_region" {
  description = "AWS Region"
  type        = string
  default     = "ap-southeast-1"
}

variable "alert_email" {
  description = "Email nhận cảnh báo SNS"
  type        = string
}