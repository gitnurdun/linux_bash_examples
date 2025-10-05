#!/bin/bash

# This script demonstrates file operations in bash

# Checking if a file exists
filename="test_file.txt"

if [ -f "$filename" ]; then
    echo "File $filename exists"
else
    echo "File $filename does not exist"
fi

# Creating a file
echo "Creating a test file..."
echo "This is line 1" > "$filename"
echo "This is line 2" >> "$filename"
echo "This is line 3" >> "$filename"

# Reading a file line by line
echo "=== Reading file line by line ==="
while IFS= read -r line; do
    echo "Line: $line"
done < "$filename"

# Reading entire file content
echo "=== Reading entire file ==="
content=$(cat "$filename")
echo "File content:"
echo "$content"

# File information
echo "=== File information ==="
if [ -f "$filename" ]; then
    echo "File size: $(stat -c%s "$filename") bytes"
    echo "File permissions: $(stat -c%A "$filename")"
    echo "Last modified: $(stat -c%y "$filename")"
fi

# Copying files
echo "=== Copying files ==="
cp "$filename" "copy_of_$filename"
echo "File copied to copy_of_$filename"

# Moving/renaming files
echo "=== Moving files ==="
mv "copy_of_$filename" "renamed_$filename"
echo "File renamed to renamed_$filename"

# Deleting files
echo "=== Deleting files ==="
rm -f "renamed_$filename"
echo "File deleted"

# Working with directories
dirname="test_directory"

# Creating directory
echo "=== Creating directory ==="
mkdir -p "$dirname"
echo "Directory $dirname created"

# Checking if directory exists
if [ -d "$dirname" ]; then
    echo "Directory $dirname exists"
else
    echo "Directory $dirname does not exist"
fi

# Listing directory contents
echo "=== Directory contents ==="
ls -la "$dirname"

# Creating files in directory
echo "Creating files in directory..."
touch "$dirname/file1.txt" "$dirname/file2.txt" "$dirname/file3.txt"

# Recursive directory listing
echo "=== Recursive directory listing ==="
ls -R "$dirname"

# Deleting directory and contents
echo "=== Deleting directory ==="
rm -rf "$dirname"
echo "Directory deleted"

# File permissions
echo "=== File permissions ==="
echo "This is a permission test file" > perm_test.txt

# Changing permissions
chmod 755 perm_test.txt
echo "Permissions set to 755"

# Checking permissions
permissions=$(stat -c%A perm_test.txt)
echo "Current permissions: $permissions"

# Changing ownership (requires sudo, so commented out)
# chown user:group perm_test.txt

# Deleting test file
rm -f perm_test.txt
echo "Permission test file deleted"

# Finding files
echo "=== Finding files ==="
# Find all .sh files in current directory and subdirectories
echo "All .sh files:"
find . -name "*.sh" -type f

# Find files modified in the last 7 days
echo "Files modified in last 7 days:"
find . -type f -mtime -7

# Text processing with grep
echo "=== Text processing ==="
echo "apple" > fruits.txt
echo "banana" >> fruits.txt
echo "orange" >> fruits.txt
echo "apple pie" >> fruits.txt
echo "banana split" >> fruits.txt

# Search for lines containing "apple"
echo "Lines containing 'apple':"
grep "apple" fruits.txt

# Case insensitive search
echo "Case insensitive search for 'APPLE':"
grep -i "APPLE" fruits.txt

# Search for lines that start with "a"
echo "Lines starting with 'a':"
grep "^a" fruits.txt

# Search for lines that end with "e"
echo "Lines ending with 'e':"
grep "e$" fruits.txt

# Count lines, words, and characters
echo "=== File statistics ==="
echo "Lines: $(wc -l < fruits.txt)"
echo "Words: $(wc -w < fruits.txt)"
echo "Characters: $(wc -c < fruits.txt)"

# Deleting test files
rm -f fruits.txt
rm -f test_file.txt

echo "File operations demo completed"