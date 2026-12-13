# Day 11 - Amazon S3 Security Best Practices

## 1. What is Amazon S3?
Amazon Simple Storage Service (S3) is an object storage service used to store and retrieve data.

## 2. S3 Bucket
A bucket is a container used to store objects in Amazon S3.

## 3. S3 Objects
Objects are files and their associated data stored inside a bucket.

## 4. Block Public Access
S3 Block Public Access helps prevent public access to buckets and objects.

It protects data from accidental public exposure.

## 5. S3 Access Control
Access to S3 resources can be controlled using:
- IAM policies
- Bucket policies
- Access Point policies
- Access Control Lists (ACLs), where enabled

## 6. Encryption
Encryption protects data stored in S3.

S3 supports server-side encryption to protect objects at rest.

## 7. Versioning
Versioning keeps multiple versions of an object in a bucket and can help recover from accidental changes or deletion.

## 8. Logging and Monitoring
S3 access activity can be monitored using AWS logging and monitoring services.

## 9. Security Best Practices
- Keep Block Public Access enabled unless public access is specifically required.
- Use least-privilege IAM permissions.
- Review bucket policies regularly.
- Enable encryption.
- Enable versioning when recovery is required.
- Monitor access to sensitive data.
- Never store credentials or secrets in S3 without appropriate protection.

## Summary
I learned the basic security practices for Amazon S3, including Block Public Access, access control, encryption, versioning and monitoring.

## Status
- Reading and theory: Completed.
- Notes: Completed.
- AWS S3 hands-on practical: Completed.
