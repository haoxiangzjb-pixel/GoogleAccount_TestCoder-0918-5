# R script to create a bar chart

# Sample data
x <- c('Type 1', 'Type 2', 'Type 3', 'Type 4', 'Type 5')
y <- c(34, 67, 23, 56, 45)

# Create bar chart
barplot(y, 
        names.arg = x,
        main = 'Distribution by Type',
        xlab = 'Type',
        ylab = 'Count',
        col = 'coral',
        border = 'darkred')
