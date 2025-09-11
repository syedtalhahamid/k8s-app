pipeline {
    agent any
    environment {
        DOCKERHUB_USER = credentials('dockerhub-user')
        DOCKERHUB_PASS = credentials('dockerhub-pass')
    }
    stages {

        stage('Checkout Code') {
            steps { git url: 'https://github.com/<user>/flask-devops-pipeline.git', branch: 'master' }
        }

        stage('Terraform Apply') {
            steps {
                dir('terraform') {
                    sh 'terraform init'
                    sh 'terraform apply -auto-approve'
                }
            }
        }

        stage('Build & Push Docker Images') {
            steps {
                script {
                    for(i=1; i<=7; i++){
                        sh "docker build -t ${DOCKERHUB_USER}/service${i}:latest ./service${i}"
                        sh "echo ${DOCKERHUB_PASS} | docker login -u ${DOCKERHUB_USER} --password-stdin"
                        sh "docker push ${DOCKERHUB_USER}/service${i}:latest"
                    }
                }
            }
        }

        stage('Deploy via Ansible') {
            steps {
                dir('ansible') {
                    sh 'ansible-playbook -i inventory.ini deploy_docker.yml --ask-become-pass'
                }
            }
        }

        stage('Deploy on Kubernetes') {
            steps {
                dir('k8s') {
                    sh 'kubectl apply -f flask-deploy.yaml'
                }
            }
        }
    }
    post { always { echo 'Pipeline Completed' } }
}
