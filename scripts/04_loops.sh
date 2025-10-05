#!/bin/bash

# This script demonstrates different types of loops in bash

# For loop with a list of values
echo "=== For loop with list ==="
for i in 1 2 3 4 5; do
    echo "Iteration $i"
done

# For loop with range (brace expansion)
echo -e "\n=== For loop with range ==="
for i in {1..5}; do
    echo "Count: $i"
done

# For loop with range and increment
echo -e "\n=== For loop with range and increment ==="
for i in {0..10..2}; do
    echo "Even number: $i"
done

# For loop with arithmetic expression
echo -e "\n=== For loop with arithmetic ==="
for ((i=1; i<=5; i++)); do
    echo "Counter: $i"
done

# For loop through files in directory
echo -e "\n=== For loop through files ==="
for file in *.sh; do
    if [ -f "$file" ]; then
        echo "Script file: $file"
    fi
done

# While loop
echo -e "\n=== While loop ==="
counter=1
while [ $counter -le 5 ]; do
    echo "While loop iteration: $counter"
    ((counter++))
done

# While loop with read (reading from stdin)
echo -e "\n=== While loop with read ==="
echo "Enter some text (press Ctrl+D to end):"
while read line; do
    echo "You entered: $line"
done

# Until loop
echo -e "\n=== Until loop ==="
count=1
until [ $count -gt 5 ]; do
    echo "Until loop count: $count"
    ((count++))
done

# Nested loops
echo -e "\n=== Nested loops ==="
for i in {1..3}; do
    for j in {1..3}; do
        echo "Outer: $i, Inner: $j"
    done
done

# Loop control: break and continue
echo -e "\n=== Loop with break ==="
for i in {1..10}; do
    if [ $i -eq 6 ]; then
        echo "Breaking at $i"
        break
    fi
    echo "Number: $i"
done

echo -e "\n=== Loop with continue ==="
for i in {1..10}; do
    if [ $i -eq 5 ]; then
        echo "Skipping $i"
        continue
    fi
    echo "Number: $i"
done