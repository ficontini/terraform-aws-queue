resource "aws_sqs_queue" "this" {
  name                      = var.name
  message_retention_seconds = var.retention_days * 86400
  redrive_policy            = var.dlq_arn != null ? jsonencode({ deadLetterTargetArn = var.dlq_arn, maxReceiveCount = 3 }) : null
  tags = {
    ManagedBy = "terraform"
  }
}