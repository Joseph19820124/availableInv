variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "aws_profile" {
  description = "本地 AWS CLI profile(已测过的 aws-10)"
  type        = string
  default     = "aws-10"
}

variable "app_name" {
  type    = string
  default = "availableinv"
}

variable "container_port" {
  type    = number
  default = 8080
}

variable "cpu" {
  type    = number
  default = 512
}

variable "memory" {
  type    = number
  default = 1024
}

variable "desired_count" {
  type    = number
  default = 1
}

variable "image_tag" {
  description = "ECS 运行的镜像 tag"
  type        = string
  default     = "latest"
}

# CI/CD —— GitHub 源
variable "github_repo_id" {
  description = "owner/repo,用于 CodePipeline 源"
  type        = string
  default     = "Joseph19820124/availableInv"
}

variable "github_branch" {
  type    = string
  default = "main"
}
