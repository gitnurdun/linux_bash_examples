#!/bin/bash

# This script demonstrates conditional statements in bash

# Simple if statement
number=10

if [ $number -gt 5 ]; then
    echo "Number is greater than 5"
fi

# If-else statement
if [ $number -lt 5 ]; then
    echo "Number is less than 5"
else
    echo "Number is not less than 5"
fi

# If-elif-else statement
if [ $number -lt 5 ]; then
    echo "Number is less than 5"
elif [ $number -eq 10 ]; then
    echo "Number is equal to 10"
else
    echo "Number is greater than 5 but not equal to 10"
fi

# String comparisons
name="John"

if [ "$name" = "John" ]; then
    echo "Hello, John!"
elif [ "$name" = "Jane" ]; then
    echo "Hello, Jane!"
else
    echo "Hello, stranger!"
fi

# File conditionals
file="01_hello_world.sh"

if [ -f "$file" ]; then
    echo "File $file exists and is a regular file"
fi

if [ -r "$file" ]; then
    echo "File $file is readable"
fi

if [ -w "$file" ]; then
    echo "File $file is writable"
fi

if [ -x "$file" ]; then
    echo "File $file is executable"
fi

# Multiple conditions with AND (&&)
age=25
has_license=true

if [ $age -ge 18 ] && [ "$has_license" = true ]; then
    echo "You can drive legally"
fi

# Multiple conditions with OR (||)
is_weekend=false
is_holiday=true

if [ "$is_weekend" = true ] || [ "$is_holiday" = true ]; then
    echo "You don't have to go to work today"
fi

# Nested conditions
score=85

if [ $score -ge 60 ]; then
    echo "You passed the exam"
    
    if [ $score -ge 90 ]; then
        echo "Excellent work!"
    elif [ $score -ge 80 ]; then
        echo "Good job!"
    else
        echo "You passed, but could do better"
    fi
else
    echo "You failed the exam"
fi

# Case statement
fruit="apple"

case $fruit in
    "apple")
        echo "It's an apple"
        ;;
    "banana")
        echo "It's a banana"
        ;;
    "orange")
        echo "It's an orange"
        ;;
    *)
        echo "It's some other fruit"
        ;;
esac