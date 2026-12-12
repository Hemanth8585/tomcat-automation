# Tomcat Deployment Automation Lab

## Purpose
Practise repeatable application deployments using Git, Docker,
Kubernetes, Bash and Jenkins.

## Current workflow
1. Store application files and automation scripts in GitHub.
2. Start Jenkins manually and select v1 or v2.
3. Check both Bash scripts for syntax errors.
4. Deploy the selected existing Docker image to local Kubernetes.
5. Wait for the rollout to complete.
6. Verify the application version through an HTTP smoke test.
7. Stop the temporary port-forward process.

## Current scope
This project runs locally using Docker Desktop Kubernetes.
AWS ECR, EKS and Terraform infrastructure are planned extensions.
