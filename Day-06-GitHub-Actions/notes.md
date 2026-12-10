
# Day 6 - GitHub Actions CI Security Pipeline

## What I learned
GitHub Actions is a platform used to automate software development workflows.

It helps automate testing, building and security scanning.

## Practical work
- Created a GitHub Actions workflow.
- Configured the workflow to run on push and pull requests.
- Used GitHub Actions runner.
- Set up Node.js 22.
- Checked Node.js application syntax.
- Built a Docker image.
- Added Trivy security scanning.

## Pipeline steps
1. Checkout repository code.
2. Set up Node.js.
3. Check application syntax.
4. Build Docker image.
5. Scan the image using Trivy.

## Troubleshooting
The first workflow run failed because the specified Trivy Action version could not be found.

I corrected the action reference and pushed the changes again.

The next workflow run completed successfully with a green check mark.

## Summary
I learned how to automate application checks, Docker builds and security scanning using GitHub Actions.
