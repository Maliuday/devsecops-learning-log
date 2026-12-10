
# Day 6 - GitHub Actions Commands

## GitHub CLI authentication
- gh auth status

## Check workflow runs
- gh run list --limit 5

## View workflow details
- gh run view

## View failed logs
- gh run view RUN_ID --log-failed

## Check workflow file
- ls -la .github/workflows/
- cat .github/workflows/ci.yml

## Git commands
- git add .github/workflows/ci.yml
- git commit -m "Add GitHub Actions CI security pipeline"
- git push origin main

## Note
The actual workflow file is maintained in the devsecops-secure-pipeline repository.
