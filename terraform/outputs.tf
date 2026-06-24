output "alb_url" {
  description = "服务访问地址"
  value       = "http://${aws_lb.app.dns_name}"
}

output "ecr_repository_url" {
  value = aws_ecr_repository.app.repository_url
}

output "ecs_cluster" {
  value = aws_ecs_cluster.main.name
}

output "ecs_service" {
  value = aws_ecs_service.app.name
}

output "codepipeline_name" {
  value = aws_codepipeline.app.name
}

output "github_connection_arn" {
  description = "需在控制台授权(PENDING→AVAILABLE)后 CodePipeline 才能拉 GitHub"
  value       = aws_codestarconnections_connection.github.arn
}
