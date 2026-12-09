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
        stage('Deploy and verify') {
            steps {
                sh 'bash deploy-local.sh "$VERSION"'
            }
        }
    }
}
