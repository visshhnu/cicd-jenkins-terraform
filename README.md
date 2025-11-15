# cicd-jenkins-terraform
Example Jenkins pipeline and a simple Terraform module to demonstrate CI/CD + IaC workflow.

## Jenkins
- Pipeline builds Docker image, (optionally) runs tests, pushes to Docker Hub, and deploys to Kubernetes.
- Create Jenkins credentials (dockerhub-creds) and configure Kubernetes context on the Jenkins agent.

## Terraform
1. Install Terraform
2. Configure AWS credentials (environment or profile)
3. `cd terraform && terraform init && terraform apply -auto-approve`