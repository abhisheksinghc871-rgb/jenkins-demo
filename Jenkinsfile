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

        stage('Build') {
            steps {
                echo '=== BUILD STAGE ==='
                echo "Building ${env.APP_NAME} for ${params.ENVIRONMENT}"
                sh 'chmod +x build.sh'
                sh './build.sh'
            }
        }

        stage('Test') {
    	    when {
        	expression { params.SKIP_TESTS == false }
    	    }
    	    steps {
       		 echo '=== TEST STAGE ==='
       		 sh 'test -f dist/build-info.txt'
       		 sh 'echo Test passed'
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
