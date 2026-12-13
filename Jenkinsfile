
pipeline {
    agent any

    environment {
        DOCKER_IMAGE = 'shmuel1984/hello-world'
        IMAGE_TAG = 'v1'
    }

    stages {
        stage('Clone Repository') {
            steps {
                git branch: 'main',
                    url: 'https://github.com/hubgitsam/Final_project.git'
            }
        }

        stage('Docker Build') {
            steps {
                sh '''
                    docker build -t $DOCKER_IMAGE:$IMAGE_TAG .
                '''
            }
        }

        stage('Docker Tag') {
            steps {
                sh '''
                    docker tag $DOCKER_IMAGE:$IMAGE_TAG $DOCKER_IMAGE:latest
                '''
            }
        }

        stage('Trivy Scan') {
            steps {
                sh '''
                    trivy image --ignore-unfixed --exit-code 1 --severity HIGH,CRITICAL \
                        $DOCKER_IMAGE:$IMAGE_TAG
                '''
            }
        }

        stage('Docker Hub Push') {
            steps {
                withCredentials([usernamePassword(
                    credentialsId: 'dockerhub-credentials',
                    usernameVariable: 'DOCKER_USER',
                    passwordVariable: 'DOCKER_PASSWORD'
                )]) {
                    sh '''
                        set +x
                        echo "$DOCKER_PASSWORD" | docker login \
                            -u "$DOCKER_USER" --password-stdin
                        docker push $DOCKER_IMAGE:$IMAGE_TAG
                        docker push $DOCKER_IMAGE:latest
                        docker logout
                    '''
                }
            }
        }

        stage('Run Docker Container') {
            steps {
                sh '''
                    docker stop final-project || true
                    docker rm final-project || true
                    docker run -d -p 5000:5000 \
                        --name final-project \
                        $DOCKER_IMAGE:$IMAGE_TAG
                '''
            }
        }
    }
}

