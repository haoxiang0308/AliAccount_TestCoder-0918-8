# Makefile for C++ project
# Defines build, test, and clean targets

CXX = g++
CXXFLAGS = -Wall -Wextra -std=c++17
LDFLAGS = 
SOURCES = $(wildcard *.cpp)
OBJECTS = $(SOURCES:.cpp=.o)
TARGET = main

# Default target
all: build

# Build target
build: $(TARGET)

$(TARGET): $(OBJECTS)
	$(CXX) $(OBJECTS) -o $(TARGET) $(LDFLAGS)

%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Test target (assumes you have test files)
test: build
	@echo "Running tests..."
	# Add your test execution command here
	# For example: ./test_runner
	# Or run your built executable with test inputs
	# ./$(TARGET) < test_input.txt

# Clean target
clean:
	rm -f $(OBJECTS) $(TARGET)

# Additional clean for test artifacts if needed
distclean: clean
	rm -f *.out *.log

.PHONY: all build test clean distclean