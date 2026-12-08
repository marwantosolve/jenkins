pipeline {
    agent any

    options {
        disableConcurrentBuilds()
    }

    parameters {
        choice(name: 'TARGET_ENV', choices: ['dev', 'stg', 'prod'], description: 'Terraform environment and workspace')
    }

    environment {
        TF_IMAGE = 'zenika/terraform-aws-cli:latest'
        TF_STATE_VOLUME = 'jenkins-terraform-state'
    }

    stages {
        stage('Prepare') {
            steps {
                sh '''
                    if ! docker volume inspect "$TF_STATE_VOLUME" >/dev/null 2>&1; then
                        echo "Restore the Terraform state volume '$TF_STATE_VOLUME' on this Docker host." >&2
                        exit 1
                    fi
                    docker pull "$TF_IMAGE"
                '''
                script {
                    env.TF_CONTAINER = sh(returnStdout: true, script: '''
                        docker create --mount "type=volume,source=$TF_STATE_VOLUME,target=/terraform-state" \\
                            --env TF_IN_AUTOMATION=true --env TF_DATA_DIR=/tmp/terraform-data \\
                            --entrypoint /bin/sh "$TF_IMAGE" -ec 'exec sleep infinity'
                    ''').trim()
                }
                sh '''
                    docker start "$TF_CONTAINER" >/dev/null
                    docker exec "$TF_CONTAINER" mkdir -p /tmp/code_terraform
                    docker cp code_terraform/. "$TF_CONTAINER:/tmp/code_terraform"
                '''
            }
        }

        stage('Init and Plan') {
            steps {
                withCredentials([usernamePassword(
                    credentialsId: 'aws',
                    usernameVariable: 'AWS_ACCESS_KEY_ID',
                    passwordVariable: 'AWS_SECRET_ACCESS_KEY'
                )]) {
                    sh '''
                        docker exec --env AWS_ACCESS_KEY_ID --env AWS_SECRET_ACCESS_KEY --env TARGET_ENV \\
                            --workdir /tmp/code_terraform "$TF_CONTAINER" /bin/sh -ec '
                            terraform init -input=false -no-color -lockfile=readonly \\
                                -backend-config=path=/terraform-state/terraform.tfstate \\
                                -backend-config=workspace_dir=/terraform-state/terraform.tfstate.d

                            if ! terraform workspace select "$TARGET_ENV"; then
                                terraform workspace new "$TARGET_ENV"
                            fi

                            terraform plan -input=false -no-color -lock-timeout=60s \\
                                -var-file="$TARGET_ENV.tfvars" -out=/tmp/reviewed.tfplan
                        '
                    '''
                }
            }
        }

        stage('Approve') {
            steps {
                input message: "Apply the reviewed Terraform plan to ${params.TARGET_ENV}?", ok: 'Apply'
            }
        }

        stage('Apply') {
            steps {
                withCredentials([usernamePassword(
                    credentialsId: 'aws',
                    usernameVariable: 'AWS_ACCESS_KEY_ID',
                    passwordVariable: 'AWS_SECRET_ACCESS_KEY'
                )]) {
                    sh '''
                        docker exec --env AWS_ACCESS_KEY_ID --env AWS_SECRET_ACCESS_KEY \\
                            --workdir /tmp/code_terraform "$TF_CONTAINER" \\
                            terraform apply -input=false -no-color -lock-timeout=60s -auto-approve /tmp/reviewed.tfplan
                    '''
                }
            }
        }
    }

    post {
        cleanup {
            script {
                if (env.TF_CONTAINER) {
                    sh 'docker rm -f "$TF_CONTAINER" >/dev/null'
                }
            }
        }
    }
}
