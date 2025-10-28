# Makefile for compilation and cleanup

CC = gcc
CFLAGS = -Wall -g
SRCDIR = src
OBJDIR = obj
BINDIR = bin

# Find all C source files in the src directory
SOURCES = $(wildcard $(SRCDIR)/*.c)
# Generate object file names from source files
OBJECTS = $(SOURCES:$(SRCDIR)/%.c=$(OBJDIR)/%.o)
# Generate executable name from source (using the first source file)
TARGET = $(BINDIR)/$(notdir $(SOURCES:.c=))

# Default target
all: $(TARGET)

# Link the executable
$(TARGET): $(OBJECTS)
	@mkdir -p $(BINDIR)
	$(CC) $(OBJECTS) -o $@
	@echo "Linking complete: $@"

# Compile source files into object files
$(OBJDIR)/%.o: $(SRCDIR)/%.c
	@mkdir -p $(OBJDIR)
	$(CC) $(CFLAGS) -c $< -o $@
	@echo "Compiled: $< -> $@"

# Clean object files and executable
clean:
	@echo "Cleaning build files..."
	@rm -rf $(OBJDIR) $(BINDIR)
	@echo "Clean complete."

# Rebuild everything
rebuild: clean all

# Phony targets
.PHONY: all clean rebuild