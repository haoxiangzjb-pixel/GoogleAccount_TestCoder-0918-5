# Makefile for C++ project

# Compiler settings
CXX = g++
CXXFLAGS = -Wall -Wextra -std=c++17
LDFLAGS = 

# Directories
SRCDIR = src
OBJDIR = obj
BINDIR = bin
TESTDIR = test

# Source files
SOURCES = $(wildcard $(SRCDIR)/*.cpp)
OBJECTS = $(SOURCES:$(SRCDIR)/%.cpp=$(OBJDIR)/%.o)
TARGET = $(BINDIR)/main
TEST_TARGET = $(BINDIR)/test

# Default target
.PHONY: all
all: build

# Build target
.PHONY: build
build: $(TARGET)

$(TARGET): $(OBJECTS) | $(BINDIR)
	$(CXX) $(OBJECTS) -o $@ $(LDFLAGS)

$(OBJDIR)/%.o: $(SRCDIR)/%.cpp | $(OBJDIR)
	$(CXX) $(CXXFLAGS) -c $< -o $@

$(OBJDIR):
	mkdir -p $(OBJDIR)

$(BINDIR):
	mkdir -p $(BINDIR)

# Test target
.PHONY: test
test: $(TEST_TARGET)
	./$(TEST_TARGET)

$(TEST_TARGET): $(TESTDIR)/*.cpp $(OBJECTS) | $(BINDIR)
	$(CXX) $(CXXFLAGS) $(TESTDIR)/*.cpp $(OBJECTS) -o $@ $(LDFLAGS)

# Clean target
.PHONY: clean
clean:
	rm -rf $(OBJDIR) $(BINDIR)

# Help target
.PHONY: help
help:
	@echo "Available targets:"
	@echo "  build - Compile the project"
	@echo "  test  - Run tests"
	@echo "  clean - Remove generated files"
	@echo "  all   - Build the project (default)"
	@echo "  help  - Show this help message"