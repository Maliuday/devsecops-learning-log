# Day 11 - Amazon S3 Commands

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

## 4. List S3 Buckets

```bash
aws s3 ls
```

## 5. List Objects in a Bucket

```bash
aws s3 ls s3://BUCKET-NAME/
```

## 6. Check Bucket Public Access Block Configuration

```bash
aws s3api get-public-access-block --bucket BUCKET-NAME
```

## 7. Check Bucket Versioning

```bash
aws s3api get-bucket-versioning --bucket BUCKET-NAME
```

## 8. Check Bucket Encryption

```bash
aws s3api get-bucket-encryption --bucket BUCKET-NAME
```

## Important
Replace BUCKET-NAME with the actual bucket name.

These commands are for inspection. Do not change bucket permissions or delete objects without checking first.

## Status
- Commands documentation: Completed.
- AWS CLI practical: Completed.
