pipeline {
    agent any

    options {
        disableConcurrentBuilds()
    }

    environment {
        APP_NAME = 'jenkins-hello-nodejs'
        HOST_PORT = '8087'
        CONTAINER_PORT = '3000'
    }

    stages {
        stage('Build') {
            steps {
                sh 'docker build --tag "$APP_NAME" .'
            }
        }

        stage('Deploy') {
            steps {
                sh '''
                    docker rm -f "$APP_NAME" >/dev/null 2>&1 || true
                    docker run --detach --name "$APP_NAME" --publish "$HOST_PORT:$CONTAINER_PORT" "$APP_NAME"
                '''
            }
        }

        stage('Test') {
            steps {
                sh '''
                    response=$(curl -fsS --retry 5 --retry-all-errors --retry-delay 1 --max-time 5 "http://host.docker.internal:$HOST_PORT/")
                    printf '%s\\n' "$response" | grep -F 'Hello from Node.js!'
                '''
            }
        }
    }

    post {
        success {
            echo "Open http://localhost:${env.HOST_PORT}/ on the Docker host"
        }
    }
}
