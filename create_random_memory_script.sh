#!/bin/bash

# Generate a random name for the memory check script
random_name="memory_check_$(date +%s%N | sha256sum | head -c 8).sh"

# Create the script with memory checking functionality
cat > "$random_name" << 'EOF'
#!/bin/bash

# Function to check memory usage
check_memory_usage() {
    echo "Memory Usage Report - $(date)"
    echo "================================"
    
    # Display memory information using free command
    free -h
    
    echo ""
    echo "Detailed Memory Information:"
    echo "------------------------------"
    
    # Display more detailed memory info from /proc/meminfo
    echo "Total Memory: $(grep MemTotal /proc/meminfo | awk '{print $2/1024/1024 " GB"}')"
    echo "Available Memory: $(grep MemAvailable /proc/meminfo | awk '{print $2/1024/1024 " GB"}')"
    echo "Used Memory: $(free | awk 'NR==2{printf "%.2f%%", $3*100/$2}')"
    
    echo ""
    echo "Top 5 Memory-Consuming Processes:"
    echo "---------------------------------"
    ps aux --sort=-%mem | head -6
}

# Call the function
check_memory_usage
EOF

# Make the script executable
chmod +x "$random_name"

echo "Memory check script created: $random_name"
echo "To run it, execute: ./$random_name"