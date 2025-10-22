#!/bin/bash

# Generate a random name for the memory check script
random_name="memory_check_$(date +%s%N).sh"

# Content of the memory check script
memory_script_content="#!/bin/bash

# Script to check system memory usage
echo \"Memory Usage Information:\"
echo \"=========================\"

# Display memory information using free command
free -h

echo \"\"
echo \"Detailed Memory Information:\"
echo \"----------------------------\"

# Alternative way to check memory usage
cat /proc/meminfo | grep -E \"MemTotal|MemFree|MemAvailable|Buffers|Cached\"

echo \"\"
echo \"Memory Usage Percentage:\"
echo \"------------------------\"

# Calculate and display memory usage percentage
total_mem=\$(free | grep Mem | awk '{print \$2}')
used_mem=\$(free | grep Mem | awk '{print \$3}')
mem_percentage=\$((used_mem * 100 / total_mem))
echo \"Memory Usage: \$mem_percentage%\"

echo \"\"
echo \"Swap Information:\"
echo \"-----------------\"
swapon --show

echo \"\"
echo \"Script executed on: \$(date)\""

# Write the content to the randomly named file
echo "$memory_script_content" > "$random_name"

# Make the script executable
chmod +x "$random_name"

echo "Memory check script created with random name: $random_name"
echo "Location: /workspace/$random_name"