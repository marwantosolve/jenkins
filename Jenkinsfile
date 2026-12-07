pipeline {
    agent any

    stages {
        stage('Build') {
            steps {
                echo '🔨 Creating a simple web page and building Docker image...'
                sh '''
                    mkdir -p my-site
                    echo "<h1>Hello from Jenkins Pipeline! 🚀</h1><p>Built automatically on WSL.</p>" > my-site/index.html
                    printf "FROM nginx:alpine\nCOPY index.html /usr/share/nginx/html/index.html\n" > my-site/Dockerfile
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
                    curl -f http://docker.internal
                '''
            }
        }
    }

    post {
        success {
            echo '✅ Done! Open your browser and go to: http://localhost:8085'

            // mimeType: 'text/html' tells email clients (like Gmail) to render the HTML tags instead of raw code
            mail to: 'marwantosolve@gmail.com',
                 mimeType: 'text/html',
                 subject: "✅ Build Succeeded: ${env.JOB_NAME} #${env.BUILD_NUMBER}",
                 body: """
                 <html>
                 <body style="font-family: Arial, sans-serif; background-color: #f4f6f8; padding: 20px; margin: 0;">
                     <div style="max-width: 520px; margin: auto; background: #ffffff; border-radius: 8px; overflow: hidden; box-shadow: 0 2px 6px rgba(0,0,0,0.08);">
                         <!-- Green header banner -->
                         <div style="background-color: #28a745; color: #ffffff; padding: 18px 24px;">
                             <h2 style="margin: 0; font-size: 20px;">✅ Jenkins Build Succeeded</h2>
                         </div>
                         
                         <!-- Main content -->
                         <div style="padding: 24px; color: #333333; line-height: 1.6;">
                             <p style="margin-top: 0;">Your pipeline finished cleanly and your app is live!</p>
                             
                             <table style="width: 100%; border-collapse: collapse; margin: 16px 0; font-size: 14px;">
                                 <tr>
                                     <td style="padding: 8px 0; color: #666666; border-bottom: 1px solid #eeeeee;"><strong>Project:</strong></td>
                                     <td style="padding: 8px 0; border-bottom: 1px solid #eeeeee;">${env.JOB_NAME}</td>
                                 </tr>
                                 <tr>
                                     <td style="padding: 8px 0; color: #666666; border-bottom: 1px solid #eeeeee;"><strong>Build Number:</strong></td>
                                     <td style="padding: 8px 0; border-bottom: 1px solid #eeeeee;">#${env.BUILD_NUMBER}</td>
                                 </tr>
                                 <tr>
                                     <td style="padding: 8px 0; color: #666666;"><strong>Live URL:</strong></td>
                                     <td style="padding: 8px 0;"><a href="http://localhost:8085" style="color: #007bff; text-decoration: none;">http://localhost:8085</a></td>
                                 </tr>
                             </table>

                             <!-- Action button -->
                             <div style="margin-top: 24px;">
                                 <a href="${env.BUILD_URL}console" style="background-color: #28a745; color: #ffffff; padding: 10px 18px; text-decoration: none; border-radius: 5px; font-weight: bold; font-size: 14px; display: inline-block;">View Console Logs</a>
                             </div>
                         </div>
                     </div>
                 </body>
                 </html>
                 """
        }

        unsuccessful {
            echo '❌ Pipeline failed or was aborted. Sending email notification...'

            mail to: 'marwantosolve@gmail.com',
                 mimeType: 'text/html',
                 subject: "❌ Build ${currentBuild.result}: ${env.JOB_NAME} #${env.BUILD_NUMBER}",
                 body: """
                 <html>
                 <body style="font-family: Arial, sans-serif; background-color: #f4f6f8; padding: 20px; margin: 0;">
                     <div style="max-width: 520px; margin: auto; background: #ffffff; border-radius: 8px; overflow: hidden; box-shadow: 0 2px 6px rgba(0,0,0,0.08);">
                         <!-- Red header banner -->
                         <div style="background-color: #dc3545; color: #ffffff; padding: 18px 24px;">
                             <h2 style="margin: 0; font-size: 20px;">❌ Jenkins Build ${currentBuild.result}</h2>
                         </div>
                         
                         <!-- Main content -->
                         <div style="padding: 24px; color: #333333; line-height: 1.6;">
                             <p style="margin-top: 0;">Something went wrong or the build was manually stopped.</p>
                             
                             <table style="width: 100%; border-collapse: collapse; margin: 16px 0; font-size: 14px;">
                                 <tr>
                                     <td style="padding: 8px 0; color: #666666; border-bottom: 1px solid #eeeeee;"><strong>Project:</strong></td>
                                     <td style="padding: 8px 0; border-bottom: 1px solid #eeeeee;">${env.JOB_NAME}</td>
                                 </tr>
                                 <tr>
                                     <td style="padding: 8px 0; color: #666666; border-bottom: 1px solid #eeeeee;"><strong>Build Number:</strong></td>
                                     <td style="padding: 8px 0; border-bottom: 1px solid #eeeeee;">#${env.BUILD_NUMBER}</td>
                                 </tr>
                                 <tr>
                                     <td style="padding: 8px 0; color: #666666;"><strong>Status:</strong></td>
                                     <td style="padding: 8px 0; color: #dc3545; font-weight: bold;">${currentBuild.result}</td>
                                 </tr>
                             </table>

                             <!-- Action button -->
                             <div style="margin-top: 24px;">
                                 <a href="${env.BUILD_URL}console" style="background-color: #dc3545; color: #ffffff; padding: 10px 18px; text-decoration: none; border-radius: 5px; font-weight: bold; font-size: 14px; display: inline-block;">Inspect Console Logs</a>
                             </div>
                         </div>
                     </div>
                 </body>
                 </html>
                 """
        }
    }
}
