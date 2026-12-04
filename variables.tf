variable "environment" {
  type        = string
  description = "The name of the environment to produce the cluster in."
}

variable "name" {
  type        = string
  default     = "ecs-cluster"
  description = "The cluster's name. The cluster, its capacity provider, and its EC2 resources are named <environment>-<name>, so a second cluster in the same account needs its own name."
}

variable "manage_account_settings" {
  type        = bool
  default     = false
  description = "Whether this cluster manages the account-wide ECS default that enables awsvpcTrunking. Set it to false on every cluster in an account but one, so only one state owns the setting."
}

variable "vpc_id" {
  type        = string
  description = "The VPC ID."
}

variable "subnets" {
  type        = list(string)
  description = "The subnets the cluster will go in to."
}

variable "instance_type" {
  type        = string
  default     = "c7g.medium"
  description = "The instance type to use for the instances in the cluster."
}

variable "minimum_asg_size" {
  type        = number
  default     = 1
  description = "The minimum number of ec2 instances to have in the cluster."
}

variable "maximum_asg_size" {
  type        = number
  default     = 1
  description = "The maximum number of ecs instances to have in the cluster."
}

variable "container_insights_mode" {
  type        = string
  default     = "disabled"
  description = "Level of container insights to have."

  validation {
    condition     = contains(["disabled", "enabled", "enhanced"], var.container_insights_mode)
    error_message = "container_insights_mode must be disabled, enabled, or enhanced."
  }
}
