
# Day 5 - Docker and Container Security

## What I learned
Docker packages an application and its environment into a container.
Docker images are used to create containers.

## Practical work
- Installed Docker in Ubuntu WSL.
- Tested Docker using hello-world.
- Ran an Ubuntu container and created a file inside it.
- Ran an Nginx container and accessed it through localhost.
- Created a simple Node.js HTTP application.
- Built and ran a Docker image for the application.

## Container security
- Used a multi-stage Dockerfile.
- Configured the container to run as a non-root user.
- Used a read-only root filesystem.
- Dropped Linux capabilities.
- Enabled no-new-privileges.
- Used a temporary filesystem for /tmp.

## Trivy scanning
Scanned the Docker image using Trivy.
The initial scan reported HIGH and CRITICAL vulnerabilities.
Pulled the latest Node.js Alpine image, rebuilt the application
and generated a new JSON scan report.

## Project files
The practical application and Docker files are in:
devsecops-secure-pipeline

## Summary
I learned Docker basics, application containerization,
container hardening and image vulnerability scanning.
