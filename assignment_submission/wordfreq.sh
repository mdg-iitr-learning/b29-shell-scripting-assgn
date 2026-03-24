#! /bin/bash
file=$1
echo "File name is: $file"
if [ -z "$1" ]; then
    echo "Usage: $0 <filename>"
    exit 1
fi
if [ ! -f "$1" ]; then 
    echo "file not found"
    exit 1 

fi
if [ ! -s "$1" ]; then
    echo "file is empty"
    exit 1
fi
echo "Processing file: $file"
text=$(cat "$file")
text=$(echo "$text" | tr '[:upper:]' '[:lower:]')
text=$(echo "$text" | tr -d '[:punct:]')
filtered=$(echo "$text" | tr ' ' '\n' | grep -vwE "the|is|and|a|an|to|in|of|for|on|with")
most_occurred_words=$(echo "$filtered" | sort | uniq -c | sort -nr | head -5)

echo "$most_occurred_words"