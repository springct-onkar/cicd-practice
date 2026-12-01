pipeline {
    agent any

    stages {

        stage('Start') {
            steps {
                echo 'Starting CI/CD Pipeline'
            }
        }

        stage('Git Check') {
            steps {
                sh 'git --version'
            }
        }

        stage('Build') {
            steps {
                echo 'Building application'
            }
        }

        stage('Test') {
            steps {
                echo 'Testing application'
            }
        }

        stage('Deploy') {
            steps {
                echo 'Deployment successful'
            }
        }
    }
}
