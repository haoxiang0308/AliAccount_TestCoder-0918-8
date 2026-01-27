# Makefile for C++ project

CXX = g++
CXXFLAGS = -std=c++17 -Wall -Wextra -pedantic
SRCS = $(wildcard src/*.cpp)
OBJS = $(patsubst src/%.cpp,obj/%.o)
TARGET = my_project

all: build

build: $(OBJS)
	@mkdir -p bin
	$(CXX) $(CXXFLAGS) $^ -o bin/$(TARGET)

obj/%.o: src/%.cpp
	@mkdir -p obj
	$(CXX) $(CXXFLAGS) -c $< -o $@

test:
	@echo "Running tests..."
	# Add your test commands here
	# ./bin/$(TARGET)

clean:
	rm -rf obj bin $(TARGET)

.PHONY: all build clean test