#!/bin/bash

# This script demonstrates system administration tasks in bash

# User and group management
echo "=== User and group information ==="

# Current user information
echo "Current user: $(whoami)"
echo "User ID: $(id -u)"
echo "Group ID: $(id -g)"
echo "All groups for current user: $(id -G)"
echo "Group names: $(id -nG)"

# List logged in users
echo -e "\nCurrently logged in users:"
who

# Detailed login information
echo -e "\nLogin information:"
w | head -10

# System information
echo -e "\n=== System information ==="

# Hostname
echo "Hostname: $(hostname)"

# Kernel information
echo "Kernel version: $(uname -r)"

# OS information
if [ -f /etc/os-release ]; then
    echo "OS: $(grep '^NAME=' /etc/os-release | cut -d'"' -f2)"
    echo "OS Version: $(grep '^VERSION=' /etc/os-release | cut -d'"' -f2)"
fi

# CPU information
echo -e "\nCPU information:"
lscpu | grep -E 'Architecture|CPU\(s\)|Model name' | head -3

# Memory information
echo -e "\nMemory information:"
grep MemTotal /proc/meminfo

# Disk space
echo -e "\nDisk space:"
df -h | head -10

# Network information
echo -e "\n=== Network information ==="

# Network interfaces
echo "Network interfaces:"
ip link show 2>/dev/null | grep -E '^[0-9]+:' | head -5 || echo "ip command not available"

# IP addresses
echo -e "\nIP addresses:"
hostname -I 2>/dev/null || echo "hostname -I not available"

# Listening ports
echo -e "\nListening ports:"
ss -tuln 2>/dev/null | head -10 || netstat -tuln 2>/dev/null | head -10 || echo "ss/netstat not available"

# System performance monitoring
echo -e "\n=== System performance ==="

# Load average
echo "Load average: $(uptime | awk -F'load average:' '{print $2}')"

# Memory usage summary
echo -e "\nMemory usage:"
free -h | head -3

# Top processes by CPU
echo -e "\nTop 5 CPU consuming processes:"
ps aux --sort=-%cpu | head -6

# Top processes by memory
echo -e "\nTop 5 memory consuming processes:"
ps aux --sort=-%mem | head -6

# Service management (systemd)
echo -e "\n=== Service management ==="

# Check if systemd is available
if command -v systemctl &> /dev/null; then
    echo "Systemd is available"
    
    # List running services
    echo -e "\nRunning services (first 10):"
    systemctl list-units --type=service --state=running | head -10
    
    # Check status of a common service (if it exists)
    if systemctl list-unit-files | grep -q ssh; then
        echo -e "\nSSH service status:"
        systemctl is-active ssh 2>/dev/null || systemctl is-active sshd 2>/dev/null || echo "SSH service status unknown"
    fi
else
    echo "Systemd is not available"
    
    # Try traditional init system commands
    if command -v service &> /dev/null; then
        echo "Service command is available"
        echo "Example: service --status-all | head -10"
    fi
fi

# Log file analysis
echo -e "\n=== Log file analysis ==="

# Check if common log files exist
if [ -f /var/log/syslog ]; then
    echo "Recent syslog entries:"
    tail -5 /var/log/syslog
elif [ -f /var/log/messages ]; then
    echo "Recent messages entries:"
    tail -5 /var/log/messages
else
    echo "Common log files not found"
fi

# System updates (package management)
echo -e "\n=== Package management ==="

# Check which package manager is available
if command -v apt &> /dev/null; then
    echo "APT package manager detected"
    echo "To update package list: apt update"
    echo "To upgrade packages: apt upgrade"
elif command -v yum &> /dev/null; then
    echo "YUM package manager detected"
    echo "To update packages: yum update"
elif command -v dnf &> /dev/null; then
    echo "DNF package manager detected"
    echo "To update packages: dnf update"
else
    echo "No common package manager detected"
fi

# File system checks
echo -e "\n=== File system checks ==="

# Check for disk space issues
echo "Partitions with usage > 80%:"
df -h | awk '0+$5 >= 80 {print}' | grep -v '^Filesystem'

# Check for read-only file systems
echo -e "\nRead-only file systems:"
mount | grep "ro," || echo "No read-only file systems found"

# Check inode usage
echo -e "\nInode usage (>80% full):"
df -i | awk '0+$5 >= 80 {print}' | grep -v '^Filesystem'

# Backup and archive operations
echo -e "\n=== Backup operations ==="

# Create a sample directory structure for backup demo
mkdir -p /tmp/backup_demo/{dir1,dir2}
echo "File 1 content" > /tmp/backup_demo/dir1/file1.txt
echo "File 2 content" > /tmp/backup_demo/dir2/file2.txt

# Create a tar archive
echo "Creating tar archive..."
tar -czf /tmp/backup_demo.tar.gz -C /tmp backup_demo 2>/dev/null && echo "Archive created successfully" || echo "Failed to create archive"

# List archive contents
echo -e "\nArchive contents:"
tar -tzf /tmp/backup_demo.tar.gz 2>/dev/null || echo "Failed to list archive contents"

# System maintenance
echo -e "\n=== System maintenance ==="

# Check for zombie processes
zombies=$(ps aux | awk '$8 ~ /^Z/ {print}' | wc -l)
echo "Number of zombie processes: $zombies"

# Check for processes using the most file descriptors
echo -e "\nProcesses with most file descriptors (first 5):"
ls -l /proc/*/fd 2>/dev/null | grep -E '^/proc/[0-9]+' | awk -F'/' '{print $3}' | sort | uniq -c | sort -nr | head -5 || echo "Cannot check file descriptors"

# Cleanup temporary files (example)
echo -e "\nCleaning up demo files..."
rm -rf /tmp/backup_demo
rm -f /tmp/backup_demo.tar.gz
echo "Cleanup completed"

# System security checks
echo -e "\n=== Security checks ==="

# Check for world-writable directories
echo "World-writable directories (excluding /tmp):"
find / -type d -perm -0002 -not -path "/tmp*" 2>/dev/null | head -5 || echo "No world-writable directories found (or permission denied)"

# Check for files owned by deleted users
echo -e "\nFiles owned by deleted users:"
find / -nouser 2>/dev/null | head -5 || echo "No files owned by deleted users found (or permission denied)"

echo -e "\nSystem administration demo completed"