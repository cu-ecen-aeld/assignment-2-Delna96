#!/bin/bash
# writer.sh : Writes a string to a file

# Check if two arguments are provided
if [ $# -ne 2 ]
then
    echo "Error: Two arguments required"
    echo "Usage: $0 <file_path> <string_to_write>"
    exit 1
fi

# Assign arguments
WRITEFILE=$1
WRITESTR=$2

# Create the directory path if it doesn't exist
mkdir -p "$(dirname "$WRITEFILE")"

# Write the string to the file (overwrite mode)
echo "$WRITESTR" > "$WRITEFILE"

# Check if the write was successful
if [ $? -ne 0 ]
then
    echo "Error: Could not write to file $WRITEFILE"
    exit 1
fi

