pipeline {
    agent any

    parameters {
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
                sh 'bash -n deploy-local.sh && bash -n smoke-test.sh'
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
        stage('Deploy and verify') {
            steps {
                sh 'bash deploy-local.sh "$VERSION"'
            }
        }
    }
}