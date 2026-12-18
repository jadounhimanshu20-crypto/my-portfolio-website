pipeline {
    agent any
    stages {
        stage('Build Docker Image') {
            steps {
                sh 'docker build -t my-portfolio-website .'
            }
        }
        stage('Deploy') {
            steps {
                sh 'docker rm -f my-portfolio-website || true'
                sh 'docker run -d --name my-portfolio-website -p 5000:80 my-portfolio-website'
            }
        }
    }
}
