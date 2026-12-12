pipeline {
    agent any

    stages {
        stage('Clone Repository') {
            steps {
                git branch: 'main',
                    url: 'https://github.com/hubgitsam/Final_project.git'
            }
        }

        stage('Build Docker Image') {
            steps {
                sh 'docker build -t final-project .'
            }
        }

        stage('Run Docker Container') {
            steps {
                sh '''
                    docker stop final-project || true
                    docker rm final-project || true
                    docker run -d -p 5000:5000 --name final-project final-project
                '''
            }
        }
    }
}
