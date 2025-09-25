# Insurance Analytics Platform - Cloud Deployment Guide

## Overview
This document describes the containerization and cloud deployment process for the Insurance Analytics Platform.

## Architecture
- **Frontend**: React application served by Nginx in a container
- **Backend**: Python Flask ML server with scikit-learn models
- **Orchestration**: Docker Compose for local development, AWS ECS for production

## Local Development with Docker

### Prerequisites
- Docker and Docker Compose installed
- AWS CLI configured (for cloud deployment)

### Running Locally
```bash
# Build and start all services
docker-compose up --build

# Access the application
# Frontend: http://localhost:3000
# Backend API: http://localhost:5000
```

### Environment Variables
- `REACT_APP_ML_SERVER_URL`: URL for the ML server API
- `FLASK_ENV`: Flask environment (development/production)

## Cloud Deployment (AWS)

### Prerequisites
- AWS CLI configured with appropriate permissions
- ECR repositories created
- ECS cluster set up

### Deployment Steps
1. Run the deployment script: `./aws-deploy.sh`
2. Update the ECS task definition with your AWS account ID
3. Create ECS service using the task definition
4. Configure Application Load Balancer
5. Set up security groups for container communication

### Monitoring
- CloudWatch logs are configured for both containers
- Health checks are implemented for the backend service
- Container insights can be enabled for detailed monitoring

## Migration from start-servers.js
The previous concurrent startup approach using `start-servers.js` has been replaced with Docker Compose, providing:
- Consistent environment across development and production
- Better resource isolation
- Simplified dependency management
- Health checks and automatic restarts
