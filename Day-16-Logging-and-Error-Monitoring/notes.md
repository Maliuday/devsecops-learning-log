# Day 16 - Logging and Error Monitoring

## 1. What are Logs?
Logs are records of events that happen inside an application or system.
They help developers understand application behaviour and troubleshoot problems.

## 2. Log Levels
- INFO: Normal application events.
- WARN: A possible problem that needs attention.
- ERROR: An operation or application failure.
- DEBUG: Detailed information used during debugging.

## 3. Amazon CloudWatch Logs
Amazon CloudWatch Logs is an AWS service used to collect, store, search and monitor logs.

Important terms:
- Log Event: A single log entry.
- Log Stream: A sequence of log events from one source.
- Log Group: A group of related log streams.

Uses:
- Monitor application and AWS service logs.
- Search and filter log entries.
- Configure log retention.
- Create metrics and alarms from log data.

## 4. Sentry
Sentry is an application monitoring platform used to capture and investigate errors.

It can provide:
- Error messages.
- Stack traces.
- Error frequency.
- Affected user information.
- Application context useful for debugging.

## 5. CloudWatch vs Sentry
CloudWatch Logs is useful for collecting and analysing AWS and application logs.
Sentry focuses on application errors and debugging information.
Both can be used together.

## 6. Log Security
Never write passwords, API keys, access tokens, database credentials or sensitive personal information into logs.
Sensitive logs can expose confidential information to unauthorised people.

## 7. Practical Work
Created a sample application log file locally.
Used cat to view logs.
Used grep to find ERROR entries.
Used grep -c to count ERROR and WARN entries.
Configured Git to ignore local log files.

## 8. Important Note
CloudWatch AWS setup and live Sentry integration were not performed.
They require an AWS environment and a Sentry project/DSN respectively.
No live integration is claimed in this learning log.

## 9. Self-Check Answer
Never write passwords, API keys, access tokens, database credentials or sensitive personal data in logs. If exposed, this information could be accessed by unauthorised people and cause a security incident.
