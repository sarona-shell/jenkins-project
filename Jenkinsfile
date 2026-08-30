pipeline {
    agent any

    environment {
        IMAGE_NAME = 'my-flask-app'
        PORT = '8000'
    }

    stages {
        stage('Build Image') {
            steps {
                sh 'docker build -t $IMAGE_NAME:$BUILD_NUMBER .'
            }
        }

        stage('Deploy Container') {
            steps {
                sh 'docker stop running-app || true'
                sh 'docker rm running-app || true'
                sh 'docker run -d -p $PORT:$PORT --name running-app $IMAGE_NAME:$BUILD_NUMBER'
            }
        }
    }

    post {
        always {
            sh 'docker image prune -f'
        }
    }
}