# Day 10 - Amazon ECR and ECS Fargate

## 1. What is Amazon ECR?
Amazon Elastic Container Registry (ECR) is a managed service used to store and manage Docker container images.

## 2. What is a Repository in ECR?
An ECR repository stores container images. Each image can have different tags.

## 3. What is a Container Image?
A container image contains the application code, dependencies and required files to run an application.

## 4. What is Amazon ECS?
Amazon Elastic Container Service (ECS) is a container orchestration service used to run and manage containers.

## 5. What is AWS Fargate?
AWS Fargate is a serverless compute engine for containers. It allows us to run containers without managing EC2 servers.

## 6. What is an ECS Cluster?
A cluster is a logical group of tasks or services where applications run.

## 7. What is a Task Definition?
A task definition is a blueprint that describes how a container should run. It includes the image, CPU, memory, ports and other settings.

## 8. What is an ECS Task?
A task is a running instance of a task definition.

## 9. What is an ECS Service?
A service maintains the desired number of running tasks and can replace tasks when they stop.

## 10. ECR and ECS Workflow
1. Build a Docker image.
2. Create an ECR repository.
3. Push the image to ECR.
4. Create an ECS task definition.
5. Create an ECS cluster.
6. Run the task using Fargate.
7. Verify the running container.
8. Delete lab resources after completion.

## 11. Security Best Practices
- Use IAM roles with least privilege.
- Keep ECR repositories private.
- Scan container images for vulnerabilities.
- Do not store AWS access keys in code.
- Use only the required network access.
- Delete unused lab resources.

## Summary
I learned the basics of Amazon ECR, ECS, Fargate, clusters, task definitions, tasks and services.

## Status
- Theory documentation: Completed.
- Self-check: Completed.
- ECR and ECS Fargate hands-on practical: Completed.
