#!/bin/bash

# Check if we got 2 arguments
if [ $# -lt 2 ]; then
    echo "Please provide a directory and a search string"
    exit 1
fi

filesdir="$1"
searchstr="$2"

# Check if directory exists
if [ ! -d "$filesdir" ]; then
    echo "Directory does not exist"
    exit 1
fi

# Count all files
num_files=$(find "$filesdir" -type f | wc -l)

# Count matching lines
num_matching_lines=$(grep -r "$searchstr" "$filesdir" | wc -l)

# Print results
echo "The number of files are $num_files and the number of matching lines are $num_matching_lines"

