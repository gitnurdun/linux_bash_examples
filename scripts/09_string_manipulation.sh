#!/bin/bash

# This script demonstrates string manipulation in bash

# Basic string operations
my_string="Hello, Bash World!"

# String length
echo "String: $my_string"
echo "Length: ${#my_string}"

# Substring extraction
echo "Substring from position 7: ${my_string:7}"
echo "Substring from position 7, length 4: ${my_string:7:4}"

# String replacement
echo "Replace first 'l' with 'L': ${my_string/l/L}"
echo "Replace all 'l' with 'L': ${my_string//l/L}"

# String deletion
echo "Delete first 'l': ${my_string/l}"
echo "Delete all 'l': ${my_string//l}"

# Pattern matching and replacement
text="The quick brown fox jumps over the lazy dog"

# Replace first occurrence
echo "Replace first 'the' with 'THE': ${text/the/THE}"

# Replace all occurrences (case sensitive)
echo "Replace all 'the' with 'THE': ${text//the/THE}"

# Case insensitive replacement
echo "Replace all 'the' with 'THE' (case insensitive): ${text//[Tt]he/THE}"

# String comparison
str1="hello"
str2="hello"
str3="world"

if [ "$str1" = "$str2" ]; then
    echo "str1 equals str2"
fi

if [ "$str1" != "$str3" ]; then
    echo "str1 does not equal str3"
fi

# String sorting
words="zebra apple mango banana"
sorted_words=$(echo $words | tr ' ' '\n' | sort | tr '\n' ' ')
echo "Original words: $words"
echo "Sorted words: $sorted_words"

# Converting case
mixed_case="Hello World"
echo "Original: $mixed_case"
echo "To uppercase: ${mixed_case^^}"
echo "To lowercase: ${mixed_case,,}"

# Checking if string contains substring
sentence="Bash is a powerful scripting language"
search_term="powerful"

if [[ $sentence == *"$search_term"* ]]; then
    echo "Sentence contains '$search_term'"
else
    echo "Sentence does not contain '$search_term'"
fi

# Checking if string starts with prefix
prefix="Hello"

if [[ $my_string == "$prefix"* ]]; then
    echo "String starts with '$prefix'"
else
    echo "String does not start with '$prefix'"
fi

# Checking if string ends with suffix
suffix="World!"

if [[ $my_string == *"$suffix" ]]; then
    echo "String ends with '$suffix'"
else
    echo "String does not end with '$suffix'"
fi

# Trimming whitespace
spaced_string="   Hello, World!   "
echo "Original: '$spaced_string'"
echo "Trim leading: '${spaced_string#"${spaced_string%%[![:space:]]*}"}'"
echo "Trim trailing: '${spaced_string%"${spaced_string##*[![:space:]]}"}'"
echo "Trim both: '${spaced_string#"${spaced_string%%[![:space:]]*}"}'"
trimmed="${spaced_string#"${spaced_string%%[![:space:]]*}"}"
trimmed="${trimmed%"${trimmed##*[![:space:]]}"}"
echo "Trim both (simpler): '$trimmed'"

# Splitting strings
csv_data="John,Doe,30,Engineer"
IFS=',' read -ra fields <<< "$csv_data"

echo "Splitting CSV data:"
for i in "${!fields[@]}"; do
    echo "Field $i: ${fields[$i]}"
done

# Joining array elements
joined_string=$(IFS='-'; echo "${fields[*]}")
echo "Joined with '-': $joined_string"

# Regular expressions
email="user@example.com"

if [[ $email =~ ^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$ ]]; then
    echo "Valid email format: $email"
else
    echo "Invalid email format: $email"
fi

# Extracting parts with regex
if [[ $email =~ ^(.+)@(.+)$ ]]; then
    username=${BASH_REMATCH[1]}
    domain=${BASH_REMATCH[2]}
    echo "Username: $username"
    echo "Domain: $domain"
fi

# Padding strings
number=42
padded_number=$(printf "%05d" $number)
echo "Padded number: $padded_number"

# Formatting strings
name="Alice"
age=25
formatted_string=$(printf "Name: %s, Age: %d" "$name" "$age")
echo "Formatted string: $formatted_string"