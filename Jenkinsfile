pipeline {
    agent any

    environment {
        REGISTRY = "your-dockerhub-username"
        IMAGE_TAG = "${env.BUILD_NUMBER}"
        NAMESPACE = "shopwave"
    }

    stages {

        stage('Checkout Code') {
            steps {
                git branch: 'main', url: 'https://github.com/your-repo.git'
            }
        }

        stage('Build Images') {
            steps {
                script {
                    def services = ["frontend","backend","auth","cart","payment","orders","nginx"]

                    for (svc in services) {
                        sh "docker build -t $REGISTRY/$svc:$IMAGE_TAG ./$svc"
                    }
                }
            }
        }

        stage('Tag Images') {
            steps {
                echo "Tagging already handled during build"
            }
        }

        stage('Push to Registry') {
            steps {
                script {
                    docker.withRegistry('', 'docker-credentials-id') {
                        def services = ["frontend","backend","auth","cart","payment","orders","nginx"]

                        for (svc in services) {
                            sh "docker push $REGISTRY/$svc:$IMAGE_TAG"
                        }
                    }
                }
            }
        }

        stage('Update Manifests') {
            steps {
                script {
                    def services = ["frontend","backend","auth","cart","payment","orders","nginx"]

                    for (svc in services) {
                        sh """
                        sed -i 's|image: .*|image: $REGISTRY/$svc:$IMAGE_TAG|g' k8s/$svc-deployment.yaml
                        """
                    }
                }
            }
        }

        stage('Deploy to Cluster') {
            steps {
                sh "kubectl apply -f k8s/"
            }
        }

        stage('Verify Rollout') {
            steps {
                script {
                    def services = ["frontend","backend","auth","cart","payment","orders","nginx"]

                    for (svc in services) {
                        sh "kubectl rollout status deployment/$svc -n $NAMESPACE"
                    }
                }
            }
        }

        // OPTIONAL
        stage('Trivy Scan') {
            steps {
                sh "trivy image $REGISTRY/frontend:$IMAGE_TAG || true"
            }
        }

    }
}