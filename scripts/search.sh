#!/bin/bash
base="$HOME/os-lab"
data="$base/docs/words.txt"

if [ -f "$data" ]; then
    echo "Data file already exists: $data"
else
    cat > "$data" << EOF
apple
banana
apple
error: disk full
cherry
banana
apple
error: network down
EOF
    echo "Data file created: $data"
fi

echo " .txt files under $base "
find "$base" -name "*.txt"
echo "Number of .txt files: $(find "$base" -name "*.txt" | wc -l)"

echo " Lines containing 'error' "
grep -n "error" "$data"
echo "Number of error lines: $(grep -c "error" "$data")"

echo " Most frequent lines "
sort "$data" | uniq -c | sort -nr | head -3

echo " First 2 lines "
head -n 2 "$data"
echo " Last 2 lines "
tail -n 2 "$data"
echo "Lines: $(wc -l < "$data")  Words: $(wc -w < "$data")"

report="$base/search_report.log"
echo "Search report - $(date)" > "$report"
echo "Number of .txt files: $(find "$base" -name "*.txt" | wc -l)" >> "$report"
echo "Number of error lines: $(grep -c "error" "$data")" >> "$report"
echo "Report saved to: $report"
cat "$report"
