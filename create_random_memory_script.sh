#!/bin/bash

# Generate a random filename with .sh extension
random_filename="memory_check_$(date +%s%N | tail -c 6).sh"

# Create the memory checking script content
cat > "$random_filename" << 'EOF'
#!/bin/bash

# Script to check system memory usage
echo "Memory Usage Information:"
echo "========================="
free -h
echo ""
echo "Detailed Memory Information:"
echo "============================"
cat /proc/meminfo | grep -E "MemTotal|MemFree|MemAvailable|Buffers|Cached"
echo ""
echo "Memory Usage Percentage:"
echo "========================"
free | awk 'NR==2{printf "Memory Usage: %.2f%%\n", $3*100/$2 }'
EOF

echo "Memory checking script created with random name: $random_filename"
echo "File contents:"
cat "$random_filename"