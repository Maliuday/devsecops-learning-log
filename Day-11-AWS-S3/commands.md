# Day 11 - AWS S3 Commands

## 1. Check AWS CLI Version
aws --version

## 2. Check AWS CLI Configuration
aws configure list

## 3. Check AWS Identity
aws sts get-caller-identity

## 4. List S3 Buckets
aws s3 ls

## 5. List Objects in a Bucket
aws s3 ls s3://BUCKET-NAME/

## 6. Copy File to S3
aws s3 cp file.txt s3://BUCKET-NAME/

## 7. Download File from S3
aws s3 cp s3://BUCKET-NAME/file.txt .

## 8. Remove an S3 Object
aws s3 rm s3://BUCKET-NAME/file.txt

## Summary
Learned basic AWS CLI commands for S3
bucket and object management.

S3 hands-on practical: Completed.
