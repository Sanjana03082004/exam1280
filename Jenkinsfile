pipeline{
    agent any

    stages {
        stage('cloning repository') {
            steps{
                git url: 'https://github.com/Sanjana03082004/exam1280.git'
                git branch: 'main'
            }
        }
        stage('Build docker image') {
            steps {
                bat 'docker build -t my-image:latest .'
            }
        }
        stage('push to docker hub') {
            steps {
                bat 'docker login -u sanjana3082004 -p Saianish@123'
                bat 'docker tag my-image:latest sanjana3082004/my-image:latest'
            }
        }
        stage('run docker image') {
            steps {
                python app my-image:latest
            }
        }
    }
}