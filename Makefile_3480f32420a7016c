# Makefile with compile and clean targets

# Compiler
CC = gcc
# Compiler flags
CFLAGS = -Wall -g
# Target executable name
TARGET = program
# Source files
SOURCES = $(wildcard *.c)
# Object files
OBJECTS = $(SOURCES:.c=.o)

# Default target
all: $(TARGET)

# Compile target
$(TARGET): $(OBJECTS)
	$(CC) $(OBJECTS) -o $(TARGET)

# Rule to compile .c files to .o files
%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

# Clean target
clean:
	rm -f $(OBJECTS) $(TARGET)

# Phony targets
.PHONY: all clean