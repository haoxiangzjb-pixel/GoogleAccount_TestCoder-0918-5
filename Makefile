# Makefile for C++ project

# Compiler
CXX = g++

# Compiler flags
CXXFLAGS = -Wall -Wextra -std=c++17 -g

# Directories
SRCDIR = src
OBJDIR = obj
BINDIR = bin

# Source files (adjust these according to your project)
SOURCES = $(wildcard $(SRCDIR)/*.cpp)
OBJECTS = $(SOURCES:$(SRCDIR)/%.cpp=$(OBJDIR)/%.o)
TARGET = $(BINDIR)/main

# Test directory and test executable
TEST_DIR = tests
TEST_TARGET = $(BINDIR)/test

# Default target
all: build

# Build target
build: $(TARGET)

# Create directories if they don't exist
$(OBJDIR):
	mkdir -p $(OBJDIR)

$(BINDIR):
	mkdir -p $(BINDIR)

# Link object files to create the executable
$(TARGET): $(OBJECTS) | $(BINDIR)
	$(CXX) $(OBJECTS) -o $(TARGET)
	@echo "Build completed: $(TARGET)"

# Compile source files to object files
$(OBJDIR)/%.o: $(SRCDIR)/%.cpp | $(OBJDIR)
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Test target
test: $(TEST_TARGET)
	@echo "Running tests..."
	./$(TEST_TARGET)

# Build test executable (assuming test files are in tests directory)
$(TEST_TARGET): $(OBJECTS) $(wildcard $(TEST_DIR)/*.cpp) | $(BINDIR)
	$(CXX) $(CXXFLAGS) $(wildcard $(TEST_DIR)/*.cpp) $(OBJECTS) -o $(TEST_TARGET)

# Clean target
clean:
	rm -rf $(OBJDIR) $(BINDIR)
	@echo "Clean completed"

# Phony targets
.PHONY: all build test clean