# R script to create a scatter plot and save it with a random filename

# Generate some sample data
set.seed(123)  # for reproducibility
x <- rnorm(100, mean = 50, sd = 15)
y <- 2 * x + rnorm(100, mean = 0, sd = 10)  # linear relationship with some noise

# Create a random filename
random_string <- paste(sample(c(letters, 0:9), 10, replace = TRUE), collapse = "")
plot_filename <- paste0("scatter_plot_", random_string, ".png")

# Create the scatter plot
plot(x, y, 
     main = "Scatter Plot of X vs Y", 
     xlab = "X Values", 
     ylab = "Y Values",
     pch = 19,  # solid circles
     col = rgb(0.2, 0.4, 0.8, alpha = 0.6),  # semi-transparent blue points
     cex = 1.2)  # size of points

# Add a trend line
abline(lm(y ~ x), col = "red", lwd = 2)

# Save the plot to a file with the random name
png(plot_filename, width = 800, height = 600)
plot(x, y, 
     main = "Scatter Plot of X vs Y", 
     xlab = "X Values", 
     ylab = "Y Values",
     pch = 19,
     col = rgb(0.2, 0.4, 0.8, alpha = 0.6),
     cex = 1.2)
abline(lm(y ~ x), col = "red", lwd = 2)
dev.off()

cat("Scatter plot saved as:", plot_filename, "\n")