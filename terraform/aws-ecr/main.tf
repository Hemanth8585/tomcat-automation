resource "aws_ecr_repository" "tomcat" {
  name                 = "tomcat-automation"
  image_tag_mutability = "IMMUTABLE"
  force_delete         = false

  tags = {
    Project     = "tomcat-automation"
    Environment = "lab"
  }
}
