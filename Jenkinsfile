pipeline {
    agent any
    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }
        stage('Build Docker Image') {
            steps {
                sh 'docker build -t yourdockerhubuser/docker-hello:latest .'
            }
        }
        stage('Run Tests') {
            steps {
                echo 'No tests defined - add pytest or similar here'
            }
        }
        stage('Push Image') {
            steps {
                withCredentials([usernamePassword(credentialsId: 'dockerhub-creds', usernameVariable: 'USER', passwordVariable: 'PASS')]) {
                    sh 'echo $PASS | docker login -u $USER --password-stdin'
                    sh 'docker push yourdockerhubuser/docker-hello:latest'
                }
            }
        }
        stage('Deploy to Kubernetes') {
            steps {
                echo 'kubectl apply -f k8s/deployment.yaml'
                sh 'kubectl apply -f k8s/deployment.yaml || true'
            }
        }
    }
}