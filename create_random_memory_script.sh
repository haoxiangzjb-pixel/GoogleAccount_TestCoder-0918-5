#!/bin/bash

# Generate a random name for the script file
random_name="memory_check_$(openssl rand -hex 6).sh"

# Copy the memory check script content to the randomly named file
cat > "$random_name" << 'EOF'
#!/bin/bash

# Function to check system memory usage
check_memory_usage() {
    echo "Memory Usage Information:"
    echo "========================="
    
    # Display memory information using free command
    free -h
    
    echo ""
    echo "Detailed Memory Information:"
    echo "============================"
    
    # Get detailed memory information from /proc/meminfo
    echo "Total Memory: $(grep MemTotal /proc/meminfo | awk '{print $2/1024/1024 " GB"}')"
    echo "Available Memory: $(grep MemAvailable /proc/meminfo | awk '{print $2/1024/1024 " GB"}')"
    echo "Used Memory: $(free | awk 'NR==2{printf "%.2f GB", $3/1024/1024}')"
    
    # Calculate memory usage percentage
    total_mem=$(free | awk 'NR==2{print $2}')
    used_mem=$(free | awk 'NR==2{print $3}')
    mem_percentage=$(awk "BEGIN {printf "%.2f", ($used_mem*100)/$total_mem}")
    
    echo "Memory Usage Percentage: ${mem_percentage}%"
    
    # Provide a warning if memory usage is high
    if (( $(echo "$mem_percentage > 80" | bc -l) )); then
        echo ""
        echo "WARNING: Memory usage is high! (${mem_percentage}%)"
    elif (( $(echo "$mem_percentage > 60" | bc -l) )); then
        echo ""
        echo "NOTICE: Memory usage is moderate. (${mem_percentage}%)"
    else
        echo ""
        echo "Memory usage is normal. (${mem_percentage}%)"
    fi
}

# Call the function to check memory usage
check_memory_usage

# Optionally save the output to a file as well
echo ""
echo "Saving detailed output to memory_report_$(date +%Y%m%d_%H%M%S).txt"
free -h > "memory_report_$(date +%Y%m%d_%H%M%S).txt"
cat /proc/meminfo >> "memory_report_$(date +%Y%m%d_%H%M%S).txt"
EOF

# Make the new file executable
chmod +x "$random_name"

echo "Memory check script created with random name: $random_name"