pipeline {
    agent any
    environment {
        IMAGE_NAME = 'himanshu007/my-portfolio'
        IMAGE_TAG = 'latest'
        CONTAINER_NAME = 'my-portfolio'
    }
    stages {
        stage('Checkout') {
            steps {
                echo 'Fetching code from GitHub...'
                checkout scm
            }
        }
        stage('Build Docker Image') {
            steps {
                echo 'Building Docker Image...'
                sh 'docker build -t $IMAGE_NAME:$IMAGE_TAG .'
            }
        }
        stage('Deploy to AWS EC2') {
            steps {
                echo 'Deploying new container...'
                sh 'docker stop $CONTAINER_NAME || true'
                sh 'docker rm $CONTAINER_NAME || true'
                sh 'docker run -d --name $CONTAINER_NAME -p 80:80 $IMAGE_NAME:$IMAGE_TAG'
            }
        }
    }
    post {
        success {
            echo '✅ Deployment Successful - Website is Live!'
        }
        failure {
            echo '❌ Deployment Failed - Check Logs'
        }
        always {
            echo 'Cleaning up unused images...'
            sh 'docker image prune -f || true'
        }
    }
}
