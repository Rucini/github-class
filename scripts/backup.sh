#!/bin/bash

echo "user : $(whoami)" > log/error.log 
echo "date: $(date)" >> log/error.log
echo "uptime: $(uptime)" >> log/error.log

grep "ERROR" log/server.log | wc -l >> log/error.log

echo ""
grep -c "ERROR" log/server.log >> log/error.log

find . -name "*.log" -mtime -7

echo "file larger than  1kb"
find . -type f -size +1k 
echo ""
echo "lines in of info in server"
grep -c "INFO" log/server.log  

grep "ERROR" log/server.log | sort | uniq > log/cleanup.log
