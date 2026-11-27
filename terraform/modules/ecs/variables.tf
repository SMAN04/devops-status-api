variable "project_name" {
  description = "project name used for ECS resource names"
  type        = string
}

variable "image_uri" {
  description = "Full container image URI to deploy"
  type        = string
}

variable "execution_role_arn" {
  description = "IAM role ARN for ECS task"
  type        = string
}
variable "subnet_ids" {
  description = "Subnet IDS where ECS tasks will run"
  type        = list(string)
}

variable "ecs_security_group_id" {
  description = "Security group ID for ECS tasks"
  type        = string
}

variable "target_group_arn" {
  description = "ALB target group ARN for ECS tasks"
  type        = string
}