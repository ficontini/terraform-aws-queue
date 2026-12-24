# terraform-aws-queue

Terraform module that creates an Amazon SQS queue, with an optional dead-letter queue (DLQ).

## Usage

```hcl
module "queue" {
  source  = "app.terraform.io/<YOUR_ORG>/queue/aws"
  version = "~> 1.0"

  name           = "orders"
  retention_days = 4
  # dlq_arn      = module.dlq.arn   # optional: enables the redrive policy
}
```

## Inputs

| Name | Description | Type | Default |
|------|-------------|------|---------|
| name | Name of the queue | string | — |
| retention_days | Message retention in days | number | 4 |
| dlq_arn | ARN of a DLQ. If set, a redrive policy is added | string | null |

## Outputs

| Name | Description |
|------|-------------|
| arn | ARN of the queue |
| url | URL of the queue |