#!/bin/bash

# This script demonstrates error handling in bash

# Exit codes
# In bash, 0 means success, non-zero means error

# Checking exit status of last command
ls /existing_directory
if [ $? -eq 0 ]; then
    echo "Directory exists"
else
    echo "Directory does not exist"
fi

# Using && and || operators for simple error handling
echo "=== Using && and || ==="
ls /existing_directory && echo "Command succeeded" || echo "Command failed"

# The 'set -e' option makes the script exit immediately if any command fails
echo "=== Using set -e ==="
set -e
echo "This will execute"
# ls /nonexistent_directory  # This would cause the script to exit
echo "This won't execute if above command fails"

# Reset set -e for the rest of the script
set +e

# Using trap to handle errors
echo "=== Using trap ==="
trap 'echo "An error occurred at line $LINENO"' ERR

# Function to handle errors with more detail
error_handler() {
    echo "Error occurred in script at line: $1"
    echo "Error code: $2"
}

# Set trap to call error_handler function
trap 'error_handler $LINENO $?' ERR

# Custom error checking
check_file_exists() {
    local file=$1
    
    if [ ! -f "$file" ]; then
        echo "Error: File '$file' does not exist" >&2
        return 1
    fi
    
    return 0
}

# Using the custom error checking function
if check_file_exists "nonexistent.txt"; then
    echo "File exists"
else
    echo "File check failed"
fi

# Handling command line arguments
echo "=== Handling command line arguments ==="
if [ $# -lt 1 ]; then
    echo "Usage: $0 <filename>" >&2
    exit 1
fi

# Validating input
validate_number() {
    local input=$1
    
    # Check if input is a number
    if ! [[ "$input" =~ ^[0-9]+$ ]]; then
        echo "Error: '$input' is not a valid number" >&2
        return 1
    fi
    
    return 0
}

# Using the validation function
read -p "Enter a number: " user_input

if validate_number "$user_input"; then
    echo "You entered: $user_input"
else
    echo "Invalid input"
    exit 1
fi

# Try-catch like pattern using subshells
echo "=== Try-catch pattern ==="
if (ls /nonexistent_directory); then
    echo "Command succeeded"
else
    echo "Command failed, but script continues"
fi

# Handling signals
echo "=== Handling signals ==="
trap 'echo "Script interrupted by user"; exit 1' INT

# Uncomment the next line to test signal handling
# read -p "Press Ctrl+C to test signal handling: " dummy

# Cleanup function
cleanup() {
    echo "Cleaning up..."
    # Remove temporary files, close connections, etc.
    rm -f /tmp/temp_file_*
}

# Set trap for script exit
trap cleanup EXIT

# Create a temporary file for demonstration
touch /tmp/temp_file_demo

echo "Script completed successfully"