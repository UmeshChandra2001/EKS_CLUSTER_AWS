pipeline {
    agent any 
    stages {
        stage ('Clone the Code') {
            steps {
                git branch: 'main', url: 'https://github.com/UmeshChandra2001/EKS_CLUSTER_AWS.git'
            }
        }
        stage ('Teeraform Installize') {
            steps {
                sh 'terraform init'
            }
        }
        stage ('Terraform Formating'){
            steps {
                sh 'terraform fmt'
            }
        }
        stage ('Terraform Validating'){
            steps {
                sh 'terraform validate'
            }
        }
        stage ('Terraform Plan'){
            steps {
                sh 'terraform plan'
            }
        }
        stage ('Creating the resources'){
            steps {
                sh 'terraform apply --auto-approve'
            }
        }
        
    }
}
