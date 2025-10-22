# C++ Makefile with build, test, and clean targets

# Compiler settings
CXX = g++
CXXFLAGS = -Wall -Wextra -std=c++17 -O2
DEBUG_FLAGS = -g -DDEBUG

# Directories
SRCDIR = src
OBJDIR = obj
BINDIR = bin
TESTDIR = test

# Find all source files
SOURCES = $(wildcard $(SRCDIR)/*.cpp)
OBJECTS = $(SOURCES:$(SRCDIR)/%.cpp=$(OBJDIR)/%.o)
TARGET = $(BINDIR)/main
TEST_TARGET = $(BINDIR)/test_runner

# Default target
.PHONY: all
all: build

# Build target
.PHONY: build
build: $(TARGET)

# Create directories if they don't exist
$(OBJDIR):
	mkdir -p $(OBJDIR)

$(BINDIR):
	mkdir -p $(BINDIR)

# Compile source files into object files
$(OBJDIR)/%.o: $(SRCDIR)/%.cpp | $(OBJDIR)
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Link object files into executable
$(TARGET): $(OBJECTS) | $(BINDIR)
	$(CXX) $(CXXFLAGS) $^ -o $@

# Test target
.PHONY: test
test: $(TEST_TARGET)
	./$(TEST_TARGET)

# Create a simple test executable (example)
$(TEST_TARGET): $(OBJECTS) $(TESTDIR)/* | $(BINDIR)
	# This assumes you have test files in the test directory
	# For now, we'll just run a basic check
	@echo "Running tests..."
	@if [ -f "$(TEST_TARGET)" ]; then \
		./$(TEST_TARGET); \
	else \
		@echo "No test executable found. Build your tests first."; \
	fi

# Clean target
.PHONY: clean
clean:
	rm -rf $(OBJDIR)/*
	rm -f $(TARGET)
	rm -f $(TEST_TARGET)
	@echo "Clean complete."

# Debug build
.PHONY: debug
debug: CXXFLAGS += $(DEBUG_FLAGS)
debug: $(TARGET)
	@echo "Debug build complete."

# Help target
.PHONY: help
help:
	@echo "Available targets:"
	@echo "  build  - Compile the project"
	@echo "  test   - Run tests"
	@echo "  clean  - Remove generated files"
	@echo "  debug  - Build with debug flags"
	@echo "  all    - Build the project (default)"
	@echo "  help   - Show this help message"