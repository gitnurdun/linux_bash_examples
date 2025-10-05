#!/bin/bash

# This script demonstrates process management in bash

# Getting process information
echo "=== Current process information ==="
echo "Process ID (PID): $$"
echo "Parent Process ID (PPID): $PPID"
echo "Process name: $0"

# Listing running processes
echo -e "\n=== Listing processes ==="

# List all processes
echo "All processes (first 10):"
ps aux | head -10

# List processes for current user
echo -e "\nProcesses for current user:"
ps -u $(whoami) | head -10

# Finding specific processes
echo -e "\nFinding bash processes:"
ps aux | grep bash

# Process monitoring
echo -e "\n=== Process monitoring ==="

# Check if a specific process is running
process_name="bash"
if pgrep "$process_name" > /dev/null; then
    echo "Process '$process_name' is running"
    echo "PIDs: $(pgrep $process_name)"
else
    echo "Process '$process_name' is not running"
fi

# Getting detailed process information
echo -e "\nDetailed information for bash processes:"
for pid in $(pgrep bash); do
    echo "PID: $pid"
    ps -p $pid -o pid,ppid,cmd,etime 2>/dev/null || echo "Process $pid not found"
done

# Process control
echo -e "\n=== Process control ==="

# Start a background process
echo "Starting a background sleep process..."
sleep 30 &
bg_pid=$!

echo "Background process PID: $bg_pid"

# Check if the process is running
if kill -0 $bg_pid 2>/dev/null; then
    echo "Process $bg_pid is running"
else
    echo "Process $bg_pid is not running"
fi

# Wait for a specific time
echo "Waiting for 5 seconds..."
sleep 5

# Send a signal to the process (without terminating it)
echo "Sending SIGUSR1 to process $bg_pid"
kill -USR1 $bg_pid 2>/dev/null || echo "Could not send signal (expected for sleep command)"

# Terminate the process
echo "Terminating process $bg_pid"
kill $bg_pid

# Wait a moment for process to terminate
sleep 1

# Check if process is still running
if kill -0 $bg_pid 2>/dev/null; then
    echo "Process $bg_pid is still running"
else
    echo "Process $bg_pid has been terminated"
fi

# Process priority and scheduling
echo -e "\n=== Process priority ==="

# Run a command with high priority
echo "Running command with high priority (nice -20):"
nice -n -20 echo "High priority task" &

# Run a command with low priority
echo "Running command with low priority (nice 19):"
nice -n 19 echo "Low priority task" &

# Display current process priorities
echo -e "\nCurrent process priorities (first 10):"
ps -eo pid,ni,comm | head -10

# System resource monitoring
echo -e "\n=== System resource monitoring ==="

# Display system uptime
echo "System uptime:"
uptime

# Display current memory usage
echo -e "\nMemory usage:"
free -h

# Display disk usage
echo -e "\nDisk usage:"
df -h | head -10

# Display top processes by CPU usage
echo -e "\nTop CPU consuming processes:"
top -bn1 | head -15

# Display top processes by memory usage
echo -e "\nTop memory consuming processes:"
ps aux --sort=-%mem | head -10

# Process tree
echo -e "\n=== Process tree ==="
echo "Process tree (if pstree is available):"
if command -v pstree &> /dev/null; then
    pstree -p $$ | head -10
else
    echo "pstree command not available"
fi

# Job control
echo -e "\n=== Job control ==="

# Start some background jobs
sleep 10 &
job1_pid=$!
sleep 15 &
job2_pid=$!

echo "Started background jobs: $job1_pid and $job2_pid"

# List jobs
echo "Current jobs:"
jobs

# Bring a job to foreground (commented out to avoid hanging)
# fg %1

# Send a job to background
# bg %1

# Kill a job by job number
# kill %2

# Process groups and sessions
echo -e "\n=== Process groups ==="
echo "Current process group ID: $(ps -o pgid= -p $$)"
echo "Current session ID: $(ps -o sid= -p $$)"

# Creating a simple process monitor function
monitor_process() {
    local pid=$1
    local timeout=${2:-30}
    local count=0
    
    echo "Monitoring process $pid for $timeout seconds..."
    
    while [ $count -lt $timeout ]; do
        if kill -0 $pid 2>/dev/null; then
            echo -n "."
            sleep 1
            ((count++))
        else
            echo -e "\nProcess $pid has terminated"
            return 0
        fi
    done
    
    echo -e "\nTimeout reached. Process $pid is still running."
    return 1
}

# Example usage of monitor_process function (commented out to avoid hanging)
# sleep 20 &
# monitor_process $! 10

echo -e "\nProcess management demo completed"