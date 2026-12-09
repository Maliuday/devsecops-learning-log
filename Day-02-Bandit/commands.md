# Day 02 – Bandit Commands Reference

## 1. SSH Connection
```bash
ssh bandit0@bandit.labs.overthewire.org -p 2220
```
Connect to a remote Linux server using SSH.

## 2. File and Directory Commands
```bash
ls
ls -la
pwd
cat filename
cat ./-
cat -- "filename with spaces"
```
List files, show hidden files, print the current directory, and read files.

## 3. File Search and Identification
```bash
file ./*
find . -type f
find . -type f -size +10M
find / -type f -user username -group groupname -size 33c 2>/dev/null
```
Identify file types and search files using conditions.

## 4. Text Searching and Filtering
```bash
grep "pattern" filename
sort filename
uniq -u
sort filename | uniq -u
strings filename
```
Search, sort, filter, and extract readable strings.

## 5. Encoding and Decoding
```bash
base64 -d filename
tr 'A-Za-z' 'N-ZA-Mn-za-m' < filename
```
Decode Base64 and apply ROT13 character translation.

## 6. Compression and Archive Commands
```bash
xxd filename
xxd -r filename
gzip -d filename.gz
bzip2 -d filename.bz2
tar -xf filename
```
Work with hexadecimal data, compressed files, and archives.

## 7. SSH Key and Networking
```bash
chmod 600 private_key
ssh -i private_key username@hostname -p 2220
nc localhost 30000
```
Set secure permissions on a private key, authenticate using
