pipeline {
    agent any

    environment {
        SONARQUBE_HOST = 'http://sonarqube:9000'
        SONARQUBE_LOGIN = 'admin'
        SONARQUBE_PASSWORD = 'admin'
        PROJECT_NAME = 'MyApp'
    }

    options {
        buildDiscarder(logRotator(numToKeepStr: '10'))
        timeout(time: 1, unit: 'HOURS')
        timestamps()
    }

    stages {
        stage('Checkout') {
            steps {
                echo '📦 Checking out source code...'
                checkout scm
            }
        }

        stage('Build') {
            steps {
                echo '🔨 Building project...'
                sh '''
                    echo "Build stage executed"
                    # Add your build commands here
                    # mvn clean build
                    # or
                    # gradle build
                '''
            }
        }

        stage('SonarQube Analysis') {
            steps {
                echo '🔍 Running SonarQube analysis...'
                withSonarQubeEnv('SonarQube') {
                    sh '''
                        echo "Running SonarQube Scanner"
                        # Add your sonar-scanner command here
                        # sonar-scanner \
                        #   -Dsonar.projectKey=${PROJECT_NAME} \
                        #   -Dsonar.sources=. \
                        #   -Dsonar.host.url=${SONARQUBE_HOST} \
                        #   -Dsonar.login=${SONARQUBE_LOGIN}
                    '''
                }
            }
        }

        stage('Quality Gate') {
            steps {
                echo '⏳ Waiting for Quality Gate result...'
                timeout(time: 5, unit: 'MINUTES') {
                    waitForQualityGate abortPipeline: true
                }
            }
        }

        stage('Deploy') {
            steps {
                echo '🚀 Deploying application...'
                sh '''
                    echo "Deployment stage executed"
                    # Add your deployment commands here
                '''
            }
        }
    }

    post {
        always {
            echo '✅ Pipeline execution completed'
            cleanWs()
        }
        success {
            echo '✨ Pipeline succeeded!'
        }
        failure {
            echo '❌ Pipeline failed!'
        }
    }
}
