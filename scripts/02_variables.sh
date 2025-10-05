#!/bin/bash

# This script demonstrates different types of variables in bash

# Declaring and using variables
my_string="Hello, Bash!"
my_number=42
my_float=3.14159

# Printing variables using echo
echo "String variable: $my_string"
echo "Number variable: $my_number"
echo "Float variable: $my_float"

# Variable substitution with default values
# If MY_VAR is not set, use "default_value"
echo "Variable with default: ${MY_VAR:-default_value}"

# Command substitution - storing command output in a variable
current_date=$(date)
current_user=$(whoami)
current_dir=$(pwd)

echo "Current date: $current_date"
echo "Current user: $current_user"
echo "Current directory: $current_dir"

# Arithmetic operations with variables
a=10
b=5
sum=$((a + b))
diff=$((a - b))
product=$((a * b))
quotient=$((a / b))

echo "Arithmetic operations:"
echo "  $a + $b = $sum"
echo "  $a - $b = $diff"
echo "  $a * $b = $product"
echo "  $a / $b = $quotient"

# Special variables
echo "Script name: $0"
echo "First argument: $1"
echo "Second argument: $2"
echo "All arguments: $@"
echo "Number of arguments: $#"
echo "Exit status of last command: $?"