# Day 10 - ECR and ECS Fargate Commands

## 1. Check AWS CLI Version

```bash
aws --version
```

## 2. Check AWS CLI Configuration

```bash
aws configure list
```

## 3. Check Current AWS Identity

```bash
aws sts get-caller-identity
```

## 4. List ECR Repositories

```bash
aws ecr describe-repositories
```

## 5. List ECS Clusters

```bash
aws ecs list-clusters
```

## 6. List ECS Task Definitions

```bash
aws ecs list-task-definitions
```

## 7. List ECS Services

```bash
aws ecs list-services --cluster CLUSTER-NAME
```

## 8. List Running ECS Tasks

```bash
aws ecs list-tasks --cluster CLUSTER-NAME
```

## 9. Docker Image Commands

```bash
docker images
```

```bash
docker build -t devsecops-app .
```

## 10. ECR and ECS Practical Workflow

- Build the Docker image.
- Create a private ECR repository.
- Authenticate Docker with ECR.
- Tag and push the image.
- Create an ECS task definition.
- Create an ECS cluster using Fargate.
- Run and verify the task.

## Important
Commands containing placeholders such as CLUSTER-NAME must be updated with actual resource names before use.

Do not run delete commands against resources without checking them first.

## Status
Documentation commands: Completed.
AWS CLI and ECR/ECS hands-on: Completed.
