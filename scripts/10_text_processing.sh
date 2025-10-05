#!/bin/bash

# This script demonstrates advanced text processing with sed and awk

# Create a sample data file for demonstration
cat > employees.txt << EOF
ID,Name,Department,Salary
101,John Smith,Engineering,75000
102,Jane Doe,Marketing,65000
103,Bob Johnson,Sales,70000
104,Alice Brown,Engineering,80000
105,Charlie Wilson,HR,60000
EOF

echo "=== Sample data file ==="
cat employees.txt
echo

# Using sed for text manipulation
echo "=== Using sed ==="

# Replace all occurrences of "Engineering" with "Tech"
echo "Replace 'Engineering' with 'Tech':"
sed 's/Engineering/Tech/g' employees.txt

# Delete lines containing "Marketing"
echo -e "\nDelete lines with 'Marketing':"
sed '/Marketing/d' employees.txt

# Insert a line after the header
echo -e "\nInsert line after header:"
sed '1a\Location: New York' employees.txt

# Print only specific lines (lines 2-4)
echo -e "\nPrint lines 2-4:"
sed -n '2,4p' employees.txt

# Using awk for data processing
echo -e "\n=== Using awk ==="

# Print specific columns (Name and Salary)
echo "Name and Salary:"
awk -F',' '{print $2, $4}' employees.txt

# Print records where salary > 65000
echo -e "\nEmployees with salary > 65000:"
awk -F',' 'NR>1 && $4>65000 {print $2, $4}' employees.txt

# Calculate total salary
echo -e "\nTotal salary:"
awk -F',' 'NR>1 {sum+=$4} END {print sum}' employees.txt

# Calculate average salary
echo -e "\nAverage salary:"
awk -F',' 'NR>1 {sum+=$4; count++} END {print sum/count}' employees.txt

# Print formatted output
echo -e "\nFormatted employee list:"
awk -F',' 'NR==1 {printf "%-15s %-12s %s\n", $2, $3, $4; next} 
          NR>1  {printf "%-15s %-12s $%s\n", $2, $3, $4}' employees.txt

# Advanced awk example: Group by department
echo -e "\nEmployees grouped by department:"
awk -F',' 'NR>1 {
    dept[$3]++
    salary[$3]+=$4
}
END {
    for (d in dept) {
        printf "%-12s: %d employees, avg salary: $%.0f\n", d, dept[d], salary[d]/dept[d]
    }
}' employees.txt

# Using grep for pattern matching
echo -e "\n=== Using grep ==="

# Find all employees in Engineering
echo "Engineering employees:"
grep "Engineering" employees.txt

# Find employees with salary >= 70000 (using grep with regex)
echo -e "\nEmployees with salary >= 70000:"
grep -E '^[0-9]+,[^,]+,[^,]+,(7[5-9][0-9]{3}|[8-9][0-9]{4}|70000)' employees.txt

# Case insensitive search
echo -e "\nCase insensitive search for 'john':"
grep -i "john" employees.txt

# Using cut for column extraction
echo -e "\n=== Using cut ==="

# Extract names only (column 2)
echo "Names only:"
cut -d',' -f2 employees.txt

# Extract multiple columns
echo -e "\nID and Department:"
cut -d',' -f1,3 employees.txt

# Using sort and uniq
echo -e "\n=== Using sort and uniq ==="

# Create a file with duplicate entries for demonstration
cat > fruits.txt << EOF
apple
banana
orange
apple
banana
apple
grape
orange
EOF

echo "Original fruit list:"
cat fruits.txt

echo -e "\nSorted fruit list:"
sort fruits.txt

echo -e "\nUnique fruits:"
sort fruits.txt | uniq

echo -e "\nCount of each fruit:"
sort fruits.txt | uniq -c

echo -e "\nOnly duplicate fruits:"
sort fruits.txt | uniq -d

# Using tr for character translation
echo -e "\n=== Using tr ==="

# Convert to uppercase
echo "Uppercase conversion:"
echo "Hello, World!" | tr '[:lower:]' '[:upper:]'

# Delete specific characters
echo -e "\nDelete commas:"
echo "apple,banana,orange" | tr -d ','

# Squeeze repeated characters
echo -e "\nSqueeze repeated spaces:"
echo "hello    world" | tr -s ' '

# Using wc for counting
echo -e "\n=== Using wc ==="

echo "Lines in employees.txt: $(wc -l < employees.txt)"
echo "Words in employees.txt: $(wc -w < employees.txt)"
echo "Characters in employees.txt: $(wc -c < employees.txt)"

# Clean up temporary files
rm -f employees.txt fruits.txt

echo -e "\nText processing demo completed"