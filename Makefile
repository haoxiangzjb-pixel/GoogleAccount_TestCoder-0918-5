# Makefile for C++ project
# Contains build, test, and clean targets

# Compiler
CXX = g++

# Compiler flags
CXXFLAGS = -Wall -Wextra -std=c++17 -g

# Source directory
SRCDIR = src

# Build directory
BUILDDIR = build

# Test directory
TESTDIR = test

# Executable name
TARGET = main

# Source files (adjust these as needed for your project)
SOURCES = $(wildcard $(SRCDIR)/*.cpp)

# Object files
OBJECTS = $(SOURCES:$(SRCDIR)/%.cpp=$(BUILDDIR)/%.o)

# Test source files
TEST_SOURCES = $(wildcard $(TESTDIR)/*.cpp)
TEST_TARGET = test_runner

# Default target
.PHONY: all
all: build

# Build target
.PHONY: build
build: $(TARGET)
	@echo "Build completed successfully!"

$(TARGET): $(OBJECTS)
	$(CXX) $(OBJECTS) -o $(BUILDDIR)/$(TARGET)

$(BUILDDIR)/%.o: $(SRCDIR)/%.cpp
	@mkdir -p $(BUILDDIR)
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Test target
.PHONY: test
test: build run-tests

.PHONY: run-tests
run-tests: $(TEST_TARGET)
	@echo "Running tests..."
	./$(TESTDIR)/$(TEST_TARGET)

$(TEST_TARGET): $(OBJECTS)
	@mkdir -p $(TESTDIR)
	$(CXX) $(CXXFLAGS) $(OBJECTS) $(TEST_SOURCES) -o $(TESTDIR)/$(TEST_TARGET)

# Clean target
.PHONY: clean
clean:
	@echo "Cleaning build files..."
	@rm -rf $(BUILDDIR)/*
	@rm -rf $(TESTDIR)/*
	@echo "Clean completed!"

# Help target
.PHONY: help
help:
	@echo "Available targets:"
	@echo "  build  - Compile the project"
	@echo "  test   - Run tests"
	@echo "  clean  - Remove build artifacts"
	@echo "  help   - Show this help message"