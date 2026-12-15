pipeline {
    agent any

    parameters {
        choice(
            name: 'TARGET',
            choices: ['local', 'eks'],
            description: 'Choose the deployment environment'
        )
        choice(
            name: 'VERSION',
            choices: ['v2', 'v1'],
            description: 'Choose the Tomcat version to deploy'
        )
    }

    options {
        disableConcurrentBuilds()
    }

    stages {
        stage('Validate scripts') {
    steps {
        sh 'bash -n deploy-local.sh && bash -n deploy-eks.sh && bash -n smoke-test.sh'
        
            }
        }

        stage('Validate Terraform') {
            steps {
                dir('terraform/local-practice') {
                    sh 'terraform fmt -check'
                    sh 'terraform init -backend=false -input=false -lockfile=readonly'
                    sh 'terraform validate'
                }
            }
        }

        stage('Validate ECR configuration') {
            steps {
                dir('terraform/aws-ecr') {
                    sh 'terraform fmt -check'
                    sh 'terraform init -backend=false -input=false -lockfile=readonly'
                    sh 'terraform validate'
                }
            }
        }

        stage('Validate EKS configuration') {
            steps {
                dir('terraform/aws-eks') {
                    sh 'terraform fmt -check'
                    sh 'terraform init -backend=false -input=false -lockfile=readonly'
                    sh 'terraform validate'
                }
            }
        }

        stage('Deploy locally') {
            when {
                expression { params.TARGET == 'local' }
            }
            steps {
                sh 'bash deploy-local.sh "$VERSION"'
            }
        }

        stage('Check AWS identity') {
    when {
        expression { params.TARGET == 'eks' }
    }
    steps {
        sh 'aws sts get-caller-identity --profile tomcat-lab --query Arn --output text --no-cli-pager'
    }
}

        stage('Deploy to EKS') {
            when {
                expression { params.TARGET == 'eks' }
            }
            steps {
                sh 'bash deploy-eks.sh "$VERSION"'
            }
        }
    }
}