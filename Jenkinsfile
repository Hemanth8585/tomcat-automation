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

        stage('Deploy and verify') {
            steps {
                sh 'bash deploy-local.sh "$VERSION"'
            }
        }
    }
}
