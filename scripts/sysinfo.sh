#!/bin/bash
report="$HOME/os-lab/system_report.log"

echo "System report - $(date)" > "$report"

echo "User (whoami): current logged-in user" >> "$report"
whoami >> "$report"

echo "Host (hostname): name of this machine" >> "$report"
hostname >> "$report"

echo "Directory (pwd): current working directory" >> "$report"
pwd >> "$report"


echo "Disk usage (df -h): space used and free on each disk" >> "$report"
df -h >> "$report"

echo "Memory (free -h): RAM used and free" >> "$report"
free -h >> "$report"

echo "Processes (ps aux | head -5): first 5 running processes" >> "$report"
ps aux | head -5 >> "$report"



echo "Report saved to: $report"
cat "$report"



