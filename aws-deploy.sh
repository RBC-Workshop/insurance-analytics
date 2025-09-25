#!/bin/bash
set -e

AWS_REGION="us-east-1"
ECR_REPOSITORY_PREFIX="insurance-analytics"
CLUSTER_NAME="insurance-analytics-cluster"

docker build -f Dockerfile.frontend -t ${ECR_REPOSITORY_PREFIX}-frontend .
docker build -f Dockerfile.backend -t ${ECR_REPOSITORY_PREFIX}-backend .

AWS_ACCOUNT_ID=$(aws sts get-caller-identity --query Account --output text)

aws ecr describe-repositories --repository-names ${ECR_REPOSITORY_PREFIX}-frontend --region ${AWS_REGION} || \
    aws ecr create-repository --repository-name ${ECR_REPOSITORY_PREFIX}-frontend --region ${AWS_REGION}

aws ecr describe-repositories --repository-names ${ECR_REPOSITORY_PREFIX}-backend --region ${AWS_REGION} || \
    aws ecr create-repository --repository-name ${ECR_REPOSITORY_PREFIX}-backend --region ${AWS_REGION}

aws ecr get-login-password --region ${AWS_REGION} | docker login --username AWS --password-stdin ${AWS_ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.amazonaws.com

docker tag ${ECR_REPOSITORY_PREFIX}-frontend:latest ${AWS_ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.amazonaws.com/${ECR_REPOSITORY_PREFIX}-frontend:latest
docker tag ${ECR_REPOSITORY_PREFIX}-backend:latest ${AWS_ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.amazonaws.com/${ECR_REPOSITORY_PREFIX}-backend:latest

docker push ${AWS_ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.amazonaws.com/${ECR_REPOSITORY_PREFIX}-frontend:latest
docker push ${AWS_ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.amazonaws.com/${ECR_REPOSITORY_PREFIX}-backend:latest

aws ecs describe-clusters --clusters ${CLUSTER_NAME} --region ${AWS_REGION} || \
    aws ecs create-cluster --cluster-name ${CLUSTER_NAME} --region ${AWS_REGION}

echo "Images pushed to ECR. Next steps:"
echo "1. Create ECS task definitions"
echo "2. Create ECS service"
echo "3. Configure load balancer"
echo "4. Set up security groups"
