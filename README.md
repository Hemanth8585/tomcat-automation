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

## Prerequisites
- Ubuntu through WSL2 on Windows.
- Docker Desktop running with Ubuntu WSL integration enabled.
- Docker Desktop Kubernetes enabled.
- kubectl configured with the docker-desktop context.
- Git, Bash, curl and grep available.
- Local images tomcat-automation:v1 and tomcat-automation:v2.
- The tomcat-lab Deployment and Service already created.
- Jenkins running with Git and Pipeline support.
- Jenkins execution account able to access Docker and Kubernetes.

## Deploy from Ubuntu
Run from the project directory:

bash deploy-local.sh v2

Use v1 instead of v2 to deploy the earlier release.

## Deploy from Jenkins
1. Open tomcat-local-pipeline.
2. Select Build with Parameters.
3. Choose VERSION: v1 or v2.
4. Click Build.
5. Check Console Output for the expected version and SUCCESS.

## Verification completed
- Deployed v2 through Jenkins and confirmed Version: 2.
- Tested the v2 page while expecting version 1: test returned 1.
- Restored v1 through Jenkins and confirmed Version: 1.
- Checked the Kubernetes Deployment image: tomcat-automation:v1.
- Confirmed unsupported version v3 is rejected with exit code 2.

## Recovery approach
Select a previously tested image version in Jenkins and deploy it.
The pipeline waits for rollout and verifies the expected page version.
Recovery is manually initiated; automatic rollback is not implemented.


## Terraform practice
- Defined an input variable and output.
- Tested command-line variable overrides.
- Created a local file using the HashiCorp Local provider.
- Detected a manual file change and restored the declared content.
- Destroyed the practice resource and verified an empty resource state.
- Committed configuration and the provider lock file.
- Excluded generated files and Terraform state from Git.

## Pipeline checks
Before deployment, Jenkins checks:
1. Bash script syntax.
2. Terraform formatting.
3. Terraform provider initialization using the committed lock file.
4. Terraform configuration validity.

The pipeline does not run Terraform apply or destroy.

## AWS ECR configuration
Terraform configuration is prepared in terraform/aws-ecr.

It defines:
- AWS provider with London region (eu-west-2).
- Private ECR repository named tomcat-automation.
- Immutable image tags to prevent overwriting existing tags.
- Protection against deleting a repository that contains images.
- An output for the repository URL.

Jenkins checks formatting, initializes the provider and validates
the configuration. No ECR repository has been created in AWS.

## Completed AWS ECR exercise
- Created a private ECR repository in London using Terraform.
- Authenticated Docker using a temporary ECR token.
- Uploaded and verified Tomcat images v1 and v2.
- Viewed both images in the AWS Console.
- Deleted tagged and remaining untagged image entries.
- Destroyed the repository using Terraform.
- Confirmed empty Terraform state and RepositoryNotFoundException.

The repository is currently deleted. Configuration remains in Git
so it can be recreated for a future EKS deployment.

## AWS EKS lab — completed

- Provisioned a VPC, two public subnets, routing, IAM roles,
  an EKS cluster, and one managed EC2 worker using Terraform.
- Stored Tomcat v1 and v2 images in a private ECR repository.
- Deployed Tomcat to EKS using kubectl.
- Verified v1, upgraded to v2, and manually recovered to v1.
- Smoke tests passed for each deployed version.
- Viewed the running pod in the AWS EKS console.
- Destroyed all 17 Terraform-managed EKS resources.
- Emptied ECR and destroyed its repository.
- Confirmed the cluster and repository no longer existed.

## Jenkins deployment to EKS — completed

- Added TARGET selection: local or eks.
- Validated Bash scripts and Terraform configurations before deployment.
- Verified the AWS identity only for EKS deployments.
- Successfully deployed Tomcat v2 to EKS through Jenkins.
- Successfully recovered to v1 through Jenkins.
- Verified each release using an automated smoke test.
- Used a temporary kubeconfig and automatically cleaned up port-forwarding.
- Deleted EKS infrastructure and the ECR repository after testing.

Infrastructure creation and image uploads were performed manually.
Jenkins automated application deployment and verification using existing
infrastructure and images.

The lab used a temporary AWS login session available to Jenkins.
Unattended production authentication remains a future enhancement.

This was a single-worker learning lab, not a highly available
production environment.
