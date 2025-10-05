#!/bin/bash

# This is a simple "Hello, World!" script
# It demonstrates the basic structure of a bash script

# The shebang (#!/bin/bash) at the top tells the system to use bash to interpret this script

# Print a simple message to the terminal
echo "Hello, World!"

# Print a message with variables
name="Bash User"
echo "Hello, $name!"

# Print a message with escape sequences
echo -e "Hello,\nWorld!"  # -e enables interpretation of backslash escapes