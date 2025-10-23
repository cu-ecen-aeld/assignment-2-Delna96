#!/bin/bash

# Check if we got 2 arguments
if [ $# -lt 2 ]; then
    echo "Please provide a file path and a string to write"
    exit 1
fi

writefile="$1"
writestr="$2"

# Create the folder if it doesn't exist
mkdir -p "$(dirname "$writefile")"

# Write the string into the file
echo -n "$writestr" > "$writefile"

# Check if the file was created
if [ ! -f "$writefile" ]; then
    echo "Error: Could not create file"
    exit 1
fi

