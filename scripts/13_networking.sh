#!/bin/bash

# This script demonstrates networking operations in bash

# Network connectivity checks
echo "=== Network connectivity ==="

# Ping a host
echo "Pinging google.com (3 packets):"
ping -c 3 google.com 2>&1 | head -5

# Check if host is reachable
host="google.com"
if ping -c 1 -W 5 "$host" &> /dev/null; then
    echo "Host $host is reachable"
else
    echo "Host $host is not reachable"
fi

# Port scanning/checking
echo -e "\n=== Port checking ==="

# Function to check if a port is open
check_port() {
    local host=$1
    local port=$2
    
    # Using nc (netcat) if available
    if command -v nc &> /dev/null; then
        if nc -z -w5 "$host" "$port" 2>/dev/null; then
            echo "Port $port on $host is open"
            return 0
        else
            echo "Port $port on $host is closed"
            return 1
        fi
    # Using telnet if available
    elif command -v telnet &> /dev/null; then
        if timeout 5 telnet "$host" "$port" 2>&1 | grep -q Connected; then
            echo "Port $port on $host is open"
            return 0
        else
            echo "Port $port on $host is closed"
            return 1
        fi
    else
        echo "Neither nc nor telnet available for port checking"
        return 2
    fi
}

# Check common ports
check_port "google.com" 80
check_port "google.com" 443

# DNS lookups
echo -e "\n=== DNS lookups ==="

# Get IP address of a host
echo "IP address of google.com:"
host google.com 2>/dev/null | grep "has address" | head -1 || nslookup google.com 2>/dev/null | grep Address | tail -1 || echo "DNS lookup failed"

# Reverse DNS lookup
echo -e "\nReverse DNS lookup:"
dig -x 8.8.8.8 +short 2>/dev/null || echo "Reverse DNS lookup failed"

# Get MX records
echo -e "\nMX records for google.com:"
dig MX google.com +short 2>/dev/null || echo "MX record lookup failed"

# Network interface information
echo -e "\n=== Network interface information ==="

# List network interfaces
echo "Network interfaces:"
ip link show 2>/dev/null | grep -E '^[0-9]+:' | head -5 || ifconfig -a 2>/dev/null | grep -E '^[a-z]' | head -5 || echo "Cannot list interfaces"

# Get IP addresses
echo -e "\nIP addresses:"
hostname -I 2>/dev/null || ip addr show 2>/dev/null | grep inet | grep -v 127.0.0.1 | head -5 || ifconfig 2>/dev/null | grep inet | grep -v 127.0.0.1 | head -5 || echo "Cannot get IP addresses"

# Network statistics
echo -e "\n=== Network statistics ==="

# Show network connections
echo "Active network connections:"
ss -tuln 2>/dev/null | head -10 || netstat -tuln 2>/dev/null | head -10 || echo "Cannot show connections"

# Show established connections
echo -e "\nEstablished connections:"
ss -tn 2>/dev/null | grep ESTAB | head -5 || netstat -tn 2>/dev/null | grep ESTABLISHED | head -5 || echo "Cannot show established connections"

# Downloading content from the web
echo -e "\n=== Web operations ==="

# Check if wget or curl is available
if command -v curl &> /dev/null; then
    echo "Using curl for web operations"
    
    # Download a web page header
    echo -e "\nHTTP headers for google.com:"
    curl -I -s https://google.com | head -10
    
    # Get public IP address
    echo -e "\nPublic IP address:"
    curl -s https://api.ipify.org || echo "Failed to get public IP"
    
    # Download a file
    echo -e "\nDownloading a small file..."
    curl -s -o /tmp/sample.txt https://httpbin.org/json 2>/dev/null && echo "Download successful" || echo "Download failed"
    
elif command -v wget &> /dev/null; then
    echo "Using wget for web operations"
    
    # Download a web page header
    echo -e "\nHTTP headers for google.com:"
    wget --spider --server-response https://google.com 2>&1 | grep "HTTP/" | head -1
    
    # Get public IP address
    echo -e "\nPublic IP address:"
    wget -qO- https://api.ipify.org || echo "Failed to get public IP"
    
    # Download a file
    echo -e "\nDownloading a small file..."
    wget -q -O /tmp/sample.txt https://httpbin.org/json && echo "Download successful" || echo "Download failed"
else
    echo "Neither curl nor wget available for web operations"
fi

# API interaction example
echo -e "\n=== API interaction ==="

# Get JSON data from an API
if command -v curl &> /dev/null; then
    echo "Getting JSON data from httpbin.org:"
    response=$(curl -s https://httpbin.org/json)
    
    # Parse JSON with jq if available
    if command -v jq &> /dev/null; then
        echo "Parsed with jq:"
        echo "$response" | jq '.slideshow.title' 2>/dev/null || echo "Failed to parse JSON"
    else
        # Simple parsing with grep and sed
        echo "Parsed with grep/sed:"
        echo "$response" | grep -o '"title": "[^"]*"' | head -1
    fi
elif command -v wget &> /dev/null; then
    echo "Getting JSON data with wget:"
    response=$(wget -qO- https://httpbin.org/json)
    echo "Response length: ${#response} characters"
fi

# Network speed test (simple)
echo -e "\n=== Network speed test ==="

# Download a file and measure time
if command -v curl &> /dev/null; then
    echo "Testing download speed with a small file..."
    start_time=$(date +%s)
    curl -s -o /tmp/speedtest.tmp https://httpbin.org/bytes/102400 2>/dev/null
    end_time=$(date +%s)
    duration=$((end_time - start_time))
    echo "Downloaded 100KB in ${duration}s"
    rm -f /tmp/speedtest.tmp
fi

# Network configuration
echo -e "\n=== Network configuration ==="

# Show routing table
echo "Routing table:"
ip route show 2>/dev/null | head -5 || route -n 2>/dev/null | head -5 || echo "Cannot show routing table"

# Show DNS configuration
echo -e "\nDNS configuration:"
cat /etc/resolv.conf 2>/dev/null | grep nameserver | head -3 || echo "Cannot read DNS configuration"

# Firewall information (if available)
echo -e "\nFirewall status:"
if command -v ufw &> /dev/null; then
    ufw status 2>/dev/null | head -3 || echo "UFW status unavailable"
elif command -v firewall-cmd &> /dev/null; then
    firewall-cmd --state 2>/dev/null || echo "Firewalld status unavailable"
else
    echo "No common firewall management tool found"
fi

# Network troubleshooting
echo -e "\n=== Network troubleshooting ==="

# Trace route to a host
echo "Traceroute to google.com (first 5 hops):"
traceroute -m 5 google.com 2>/dev/null | head -6 || echo "Traceroute not available or failed"

# Check network latency
echo -e "\nNetwork latency test:"
for i in {1..3}; do
    if command -v ping &> /dev/null; then
        latency=$(ping -c 1 -W 5 google.com 2>&1 | grep time= | sed 's/.*time=\([0-9.]*\).*/\1/')
        if [ -n "$latency" ]; then
            echo "Ping $i: ${latency}ms"
        fi
    fi
done

# Clean up temporary files
rm -f /tmp/sample.txt

echo -e "\nNetworking demo completed"