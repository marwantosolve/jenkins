pipeline {
    agent any

    stages {
        stage('Build') {
            steps {
                echo '🔨 Creating a simple web page and building Docker image...'
                sh '''
                    mkdir -p my-site
                    echo "<h1>Hello from Jenkins Pipeline! 🚀</h1><p>Built automatically on WSL.</p>" > my-site/index.html
                    
                    cat <<EOF > my-site/Dockerfile
                    FROM nginx:alpine
                    COPY index.html /usr/share/nginx/html/index.html
                    EOF

                    docker build -t my-jenkins-app ./my-site
                '''
            }
        }

        stage('Deploy') {
            steps {
                echo '🚀 Running the container on port 8085...'
                sh '''
                    docker rm -f jenkins-web-demo || true
                    docker run -d --name jenkins-web-demo -p 8085:80 my-jenkins-app
                '''
            }
        }

        stage('Test') {
            steps {
                echo '🧪 Testing if the website is live...'
                sh '''
                    sleep 2
                    curl -f http://localhost:8085
                '''
            }
        }
    }

    post {
        success {
            echo '✅ Done! Open your browser and go to: http://localhost:8085'
        }
        failure {
            echo '❌ Something went wrong. Check the logs above!'
        }
    }
}
