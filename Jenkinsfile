pipeline {
    agent any

    parameters {
        choice(
            name: 'ENVIRONMENT',
            choices: ['dev', 'staging', 'prod'],
            description: 'Select deployment environment'
        )

        booleanParam(
            name: 'SKIP_TESTS',
            defaultValue: false,
            description: 'Skip test stage'
        )
    }

    environment {
        APP_NAME = 'jenkins-demo'
    }

    stages {

        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Build in Docker') {
            agent {
                docker {
                    image 'alpine:3.20'
                }
            }

            steps {
                echo '=== BUILD IN DOCKER STAGE ==='
                echo "Building ${env.APP_NAME} for ${params.ENVIRONMENT}"

                sh 'echo Running inside Docker container'
                sh 'cat /etc/os-release'

                sh 'chmod +x build.sh'
                sh './build.sh'
            }
        }

        stage('Parallel Checks') {
            parallel {

                stage('Lint Check') {
                    steps {
                        echo '=== LINT CHECK ==='
                        sh 'echo Running lint simulation'
                        sh 'sleep 5'
                        sh 'echo Lint passed'
                    }
                }

                stage('Unit Test Check') {
                    steps {
                        echo '=== UNIT TEST CHECK ==='
                        sh 'test -f dist/build-info.txt'
                        sh 'sleep 5'
                        sh 'echo Unit tests passed'
                    }
                }
            }
        }

        stage('Summary') {
            steps {
                echo '=== SUMMARY ==='
                echo "Environment : ${params.ENVIRONMENT}"
                echo "Skip Tests : ${params.SKIP_TESTS}"
                echo "Build Number: ${env.BUILD_NUMBER}"
            }
        }

        stage('Credentials Demo') {
            steps {
                echo '=== CREDENTIALS DEMO ==='

                withCredentials([
                    string(credentialsId: 'demo-secret', variable: 'MY_SECRET')
                ]) {
                    sh 'echo Secret value is: $MY_SECRET'
                }

                withCredentials([
                    usernamePassword(
                        credentialsId: 'demo-userpass',
                        usernameVariable: 'APP_USER',
                        passwordVariable: 'APP_PASS'
                    )
                ]) {
                    sh 'echo Username is: $APP_USER'
                    sh 'echo Password is: $APP_PASS'
                }
            }
        }

        stage('Archive Artifacts') {
            steps {
                echo '=== ARCHIVE STAGE ==='

                archiveArtifacts(
                    artifacts: 'dist/**',
                    fingerprint: true
                )
            }
        }

        stage('Retry Demo') {
            steps {
                echo '=== RETRY DEMO ==='

                retry(3) {
                    sh 'echo Simulating temporary failure'
                    sh 'echo Retry succeeded'
                }
            }
        }

        stage('Deploy') {
            when {
                expression { params.ENVIRONMENT == 'prod' }
            }

            steps {
                echo '=== DEPLOY STAGE ==='
                sh 'echo Deploying application to PRODUCTION'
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
            echo 'Build finished.'
        }
    }
}
