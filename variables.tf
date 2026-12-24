variable "name" {
  type        = string
  description = "Name of the SQS queue"
}
variable "retention_days" {
  type        = number
  default     = 4
  description = "Message retention period in days (1-14)"
}
variable "dlq_arn" {
  type    = string
  default = null
}