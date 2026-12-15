# Day 16 - Commands

## Create a log directory
mkdir -p logs

## Create a sample log file
cat > logs/app.log <<'EOFLOG'
2026-12-15 10:00:01 INFO Server started on port 3000
2026-12-15 10:01:12 INFO GET / received
2026-12-15 10:02:30 WARN Response time is high
2026-12-15 10:03:45 ERROR Database connection failed
2026-12-15 10:04:10 ERROR Request processing failed
EOFLOG

## Display all logs
cat logs/app.log

## Find errors
grep "ERROR" logs/app.log

## Count errors
grep -c "ERROR" logs/app.log

## Count warnings
grep -c "WARN" logs/app.log

## Ignore local log files in Git
echo 'logs/*.log' >> .gitignore

## Verify ignored file
git check-ignore -v logs/app.log
