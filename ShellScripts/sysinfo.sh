
#!/bin/bash

# Author: Nitesh Kumar
# Purpose: Display system information

echo "=================================="
echo "       SYSTEM INFORMATION"
echo "=================================="

echo "Name: Nitesh Kumar"
echo "Roll Number: 2601730042"
echo "Date: $(date)"

echo
echo "CPU Information:"
lscpu | grep "Model name"
lscpu | grep "^CPU(s):"

echo
echo "Memory Information:"
free -h | awk 'NR==2 {print "Total Memory: "$2 "\nUsed Memory: "$3}'

echo
echo "Top 3 CPU Processes:"
ps -eo pid,comm,%cpu --sort=-%cpu | head -4

echo
echo "Report generated successfully."
