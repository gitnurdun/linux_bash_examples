#!/bin/bash

# This script demonstrates arrays in bash

# Creating and accessing arrays
fruits=("apple" "banana" "orange" "grape")

# Accessing array elements
echo "First fruit: ${fruits[0]}"
echo "Second fruit: ${fruits[1]}"

# Accessing all elements
echo "All fruits: ${fruits[@]}"

# Getting array length
echo "Number of fruits: ${#fruits[@]}"

# Getting length of specific element
echo "Length of first fruit: ${#fruits[0]}"

# Adding elements to array
fruits+=("kiwi")
echo "Added kiwi: ${fruits[@]}"

# Modifying array elements
fruits[1]="mango"
echo "Changed banana to mango: ${fruits[@]}"

# Removing elements from array
unset fruits[2]  # Removes "orange"
echo "Removed third element: ${fruits[@]}"

# Iterating through array elements
echo "Iterating through fruits:"
for fruit in "${fruits[@]}"; do
    echo "  - $fruit"
done

# Iterating through array indices
echo "Iterating through indices:"
for i in "${!fruits[@]}"; do
    echo "  Index $i: ${fruits[$i]}"
done

# Associative arrays (key-value pairs) - requires bash 4+
declare -A person

# Adding key-value pairs
person[name]="John Doe"
person[age]=30
person[city]="New York"

# Accessing associative array elements
echo "Name: ${person[name]}"
echo "Age: ${person[age]}"
echo "City: ${person[city]}"

# Iterating through associative arrays
echo "Person details:"
for key in "${!person[@]}"; do
    echo "  $key: ${person[$key]}"
done

# Array slicing
numbers=(0 1 2 3 4 5 6 7 8 9)

# Getting subset of array (starting at index 2, get 4 elements)
echo "Slice from index 2, length 4: ${numbers[@]:2:4}"

# Getting elements from index to end
echo "From index 5 to end: ${numbers[@]:5}"

# Searching in arrays
search_fruit="mango"
found=false

for fruit in "${fruits[@]}"; do
    if [ "$fruit" = "$search_fruit" ]; then
        found=true
        break
    fi
done

if [ "$found" = true ]; then
    echo "$search_fruit found in fruits array"
else
    echo "$search_fruit not found in fruits array"
fi

# Reading array from user input
echo "Enter 3 colors separated by spaces:"
read -a colors
echo "You entered: ${colors[@]}"