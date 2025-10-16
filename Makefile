# Makefile for C++ project

# Compiler
CXX = g++

# Compiler flags
CXXFLAGS = -Wall -Wextra -std=c++17 -g

# Directories
SRCDIR = src
OBJDIR = obj
BINDIR = bin

# Source files (adjust these based on your project)
SOURCES = $(wildcard $(SRCDIR)/*.cpp)
OBJECTS = $(SOURCES:$(SRCDIR)/%.cpp=$(OBJDIR)/%.o)
TARGET = $(BINDIR)/main

# Test related variables
TEST_DIR = tests
TEST_OBJDIR = $(OBJDIR)/tests
TEST_SOURCES = $(wildcard $(TEST_DIR)/*.cpp)
TEST_TARGET = $(BINDIR)/test_runner

.PHONY: all build test clean run run-tests

# Default target
all: build

# Build target
build: $(TARGET)
	@echo "Build completed successfully!"

# Link the executable
$(TARGET): $(OBJECTS) | $(BINDIR)
	$(CXX) $(OBJECTS) -o $@

# Compile source files
$(OBJDIR)/%.o: $(SRCDIR)/%.cpp | $(OBJDIR)
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Create necessary directories
$(OBJDIR):
	mkdir -p $(OBJDIR)

$(BINDIR):
	mkdir -p $(BINDIR)

# Test target
test: $(TEST_TARGET)
	@echo "Running tests..."
	./$(TEST_TARGET)

# Build test executable (if test sources exist)
$(TEST_TARGET): $(OBJECTS) $(TEST_SOURCES:$(TEST_DIR)/%.cpp=$(TEST_OBJDIR)/%.o) | $(BINDIR)
	$(CXX) $(CXXFLAGS) $(OBJECTS) $(TEST_SOURCES:$(TEST_DIR)/%.cpp=$(TEST_OBJDIR)/%.o) -o $@

$(TEST_OBJDIR)/%.o: $(TEST_DIR)/%.cpp | $(TEST_OBJDIR)
	$(CXX) $(CXXFLAGS) -c $< -o $@

$(TEST_OBJDIR):
	mkdir -p $(TEST_OBJDIR)

# Clean target
clean:
	rm -rf $(OBJDIR) $(BINDIR)
	@echo "Clean completed!"

# Run the built executable
run: build
	./$(TARGET)

# Run tests
run-tests: test