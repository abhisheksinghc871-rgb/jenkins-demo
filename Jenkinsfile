pipeline {
    agent any

    environment {
        APP_ENV = 'dev'
    }

    stages {

        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Build') {
            steps {
                echo '=== BUILD STAGE ==='
                sh 'chmod +x build.sh'
                sh './build.sh'
            }
        }

        stage('Test') {
            steps {
                echo '=== TEST STAGE ==='
                sh 'test -f dist/build-info-missing.txt'
                sh 'echo Test passed: build-info-missing.txt exists'
            }
        }

    }

    post {
        success {
            echo 'Pipeline succeeded!'
        }
        failure {
            echo 'Pipeline failed!'
        }
        always {
            echo 'This runs regardless of result'
            echo "Build Number: ${env.BUILD_NUMBER}"
            echo "Job Name: ${env.JOB_NAME}"
            echo "Workspace: ${env.WORKSPACE}"
            echo "Environment: ${env.APP_ENV}"
        }
    }
}
