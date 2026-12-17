
pipeline {
    agent any

environment {
    PATH = "/home/onkarjaitalkar/.nvm/versions/node/v22.23.5/bin:${env.PATH}"
}
    stages {
        stage('Checkout') {
            steps {
                echo 'Checking out application code'
                checkout scm
            }
        }

        stage('Install Dependencies') {
            steps {
                sh '''
                    node -v
                    npm -v
                    npm install
                '''
            }
        }

        stage('Build') {
            steps {
                sh '''
                    mkdir -p build
                    cp app.js build/
                    echo "Blue-Green application build completed"
                '''
            }
        }

        stage('Test') {
            steps {
                sh '''
                    test -f build/app.js
                    grep -q "Blue-Green Deployment Practice" build/app.js
                    echo "Application test successful"
                '''
            }
        }
    }

    post {
        success {
            echo 'Build and testing completed successfully!'
        }
        failure {
            echo 'Pipeline failed. Check Console Output.'
        }
    }
}

