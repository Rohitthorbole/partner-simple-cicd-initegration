pipeline {
    agent any

    stages {
        stage('Build') {
            steps {
                echo 'Building project...'            
                }
        }

        stage('Test') {
            steps {
                echo 'Running tests...'
            }
        }

        stage('Terraform Init & Apply') {
            steps {
                echo 'Provisioning infrastructure with Terraform...'
                sh 'terraform init'
                sh 'terraform apply -auto-approve'
            }
        }

        stage('Deploy') {
            steps {
                echo 'Deploying application to EC2...'
            }
        }
    }

    post {
        success {
            echo 'Pipeline completed successfully!'
        }
        failure {
            echo 'Pipeline failed!'
        }
    }
}
