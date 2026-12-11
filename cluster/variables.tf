variable "subnet_ids" {
  type = list(string)
}

variable "security_group_id" {
  type = string
}

variable "eks_role_arn" {
  type = string
}

variable "node_role_arn" {
  type = string
}