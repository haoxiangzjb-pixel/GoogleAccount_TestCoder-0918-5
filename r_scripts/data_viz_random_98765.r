# Randomly named R script for bar chart visualization

# Generate sample data
data_labels <- c("Product A", "Product B", "Product C", "Product D")
data_values <- c(150, 230, 180, 90)

# Create a bar chart
bar_chart <- barplot(data_values,
                     names.arg = data_labels,
                     main = "Sales by Product",
                     xlab = "Products",
                     ylab = "Sales",
                     col = rainbow(length(data_values)),
                     border = "darkblue")

# Add value labels on top of bars
text(x = bar_chart, y = data_values, labels = data_values, pos = 3)

print("Bar chart with labels created successfully!")