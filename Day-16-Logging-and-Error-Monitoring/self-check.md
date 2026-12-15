# Day 16 - Self-Check

## Question
What should never be written to logs, and why?

## Answer
Passwords, API keys, access tokens, database credentials and sensitive personal information should never be written to logs. Logs may be accessible to multiple people and stored for a long time. Exposing secrets in logs can cause data leaks and security incidents.

## Practical Checklist
- [x] Understood application logs and log levels.
- [x] Learned CloudWatch Logs concepts.
- [x] Learned Sentry error monitoring concepts.
- [x] Created a sample local log file.
- [x] Practised filtering and counting logs with grep.
- [x] Added local log files to Git ignore rules.
- [ ] Performed a live CloudWatch Logs setup.
- [ ] Integrated an application with a Sentry project.

## Status
Local practical and theory completed. Live AWS CloudWatch and Sentry integration pending.
