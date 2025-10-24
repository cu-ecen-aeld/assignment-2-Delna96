#!/bin/bash

writefile=$1
writestr=$2

if [ $# -ne 2 ]; then
    echo "Error: Invalid number of arguments"
    exit 1
fi

dir=$(dirname "$writefile")
mkdir -p "$dir"

echo "$writestr" > "$writefile"

if [ $? -ne 0 ]; then
    echo "Error: Could not write to file"
    exit 1
fi

echo "File created successfully: $writefile"

