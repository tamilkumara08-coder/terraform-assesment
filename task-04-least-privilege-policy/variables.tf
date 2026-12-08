variable "account_a_id" {
  type = string
}

variable "ecr_repository_name" {
  type    = string
  default = "ci-app"
}

variable "ecs_cluster_name" {
  type    = string
  default = "ci-cluster"
}

variable "ecs_service_name" {
  type    = string
  default = "ci-app-service"
}

variable "ecs_task_definition_family" {
  type    = string
  default = "ci-app"
}

variable "ecs_task_execution_role_name" {
  type    = string
  default = "ecsTaskExecutionRole"
}

variable "ecs_task_role_name" {
  type    = string
  default = "ecsTaskRole"
}
