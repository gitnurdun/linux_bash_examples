#!/bin/bash

# This script demonstrates functions in bash

# Simple function without parameters
greet() {
    echo "Hello from function!"
}

# Calling the function
greet

# Function with parameters
greet_person() {
    local name=$1  # $1 is the first argument passed to the function
    local age=$2   # $2 is the second argument passed to the function
    
    echo "Hello, $name! You are $age years old."
}

# Calling function with parameters
greet_person "Alice" 30

# Function that returns a value (using echo)
add_numbers() {
    local num1=$1
    local num2=$2
    local sum=$((num1 + num2))
    
    # Functions can't return values directly, so we echo the result
    echo $sum
}

# Using the function result
result=$(add_numbers 10 20)
echo "The sum is: $result"

# Function with local variables
calculate_area() {
    local length=$1
    local width=$2
    local area=$((length * width))
    
    # Local variables don't affect variables with the same name outside the function
    echo "Area: $area"
}

length=5
width=3
calculate_area 10 20
echo "Original length: $length, width: $width"

# Function that checks if a number is even
is_even() {
    local number=$1
    
    if [ $((number % 2)) -eq 0 ]; then
        return 0  # 0 means success/true in bash
    else
        return 1  # Non-zero means failure/false in bash
    fi
}

# Using return values from functions
if is_even 4; then
    echo "4 is even"
else
    echo "4 is odd"
fi

# Function with variable number of arguments
print_all_args() {
    echo "All arguments passed to function:"
    for arg in "$@"; do
        echo "  - $arg"
    done
}

print_all_args apple banana cherry

# Recursive function (function that calls itself)
factorial() {
    local n=$1
    
    # Base case
    if [ $n -le 1 ]; then
        echo 1
        return
    fi
    
    # Recursive case
    local prev_factorial=$(factorial $((n - 1)))
    echo $((n * prev_factorial))
}

echo "Factorial of 5: $(factorial 5)"

# Function with default parameters
greet_with_default() {
    local name=${1:-"Guest"}  # Use "Guest" if no argument provided
    local greeting=${2:-"Hello"}  # Use "Hello" if no second argument
    
    echo "$greeting, $name!"
}

greet_with_default
greet_with_default "John"
greet_with_default "Jane" "Good morning"