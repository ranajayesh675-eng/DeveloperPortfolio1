#!/bin/bash

# Author: Your Name

echo "======================================"
echo "       SYSTEM INFORMATION REPORT"
echo "======================================"

echo "Name: Your Name"
echo "Roll Number: YOUR_ROLL_NUMBER"
echo "Date: $(date)"

echo ""
echo "CPU INFORMATION"
echo "--------------------------------------"

lscpu | grep "Model name"
lscpu | grep "^CPU(s):"

echo ""
echo "MEMORY INFORMATION"
echo "--------------------------------------"

free -h | awk '/^Mem:/ {
    print "Total Memory:", $2
    print "Used Memory:", $3
}'

echo ""
echo "TOP 3 PROCESSES BY CPU USAGE"
echo "--------------------------------------"

ps -eo pid,comm,%cpu --sort=-%cpu | head -4

echo ""
echo "======================================"
echo "Report generated successfully."
echo "======================================"
