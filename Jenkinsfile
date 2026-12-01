
pipeline {
    agent any

    stages {

        stage('Checkout') {
            steps {
                echo 'Source code checkout completed'
            }
        }

        stage('Build') {
            steps {
                echo 'Creating build directory'
                sh '''
                    mkdir -p build
                    echo "Hello from Jenkins CI/CD" > build/index.html
                    ls -l build/
                '''
            }
        }

        stage('Test') {
            steps {
                echo 'Running application tests'
                sh '''
                    test -f build/index.html
                    grep -q "Hello from Jenkins" build/index.html
                    echo "All tests passed"
                '''
            }
        }

        stage('Deploy') {
            steps {
                echo 'Deployment simulation successful'
            }
        }
    }

    post {
        success {
            echo 'Pipeline completed successfully'
        }

        failure {
            echo 'Pipeline failed. Check Console Output.'
        }
    }
}

