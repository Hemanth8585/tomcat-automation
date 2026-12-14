output "repository_url" {
  description = "ECR repository address for pushing Tomcat images"
  value       = aws_ecr_repository.tomcat.repository_url
}
