# Makefile with compile and clean targets

CC = gcc
CFLAGS = -Wall -Wextra -std=c99
SRCDIR = src
OBJDIR = obj
BINDIR = bin

# Find all C source files in the src directory
SOURCES = $(wildcard $(SRCDIR)/*.c)
# Generate object file names from source files
OBJECTS = $(SOURCES:$(SRCDIR)/%.c=$(OBJDIR)/%.o)
# Generate executable name from source files (using the first source file)
TARGET = $(BINDIR)/$(notdir $(SOURCES:.c=))

.PHONY: all clean

# Default target - compiles the program
all: $(TARGET)

# Link the executable
$(TARGET): $(OBJECTS) | $(BINDIR)
	$(CC) $(OBJECTS) -o $@ $(LDFLAGS)
	@echo "Linking complete: $@"

# Compile source files into object files
$(OBJDIR)/%.o: $(SRCDIR)/%.c | $(OBJDIR)
	$(CC) $(CFLAGS) -c $< -o $@
	@echo "Compiled: $< -> $@"

# Create necessary directories
$(OBJDIR) $(BINDIR):
	mkdir -p $@

# Clean build artifacts
clean:
	rm -rf $(OBJDIR) $(BINDIR)
	@echo "Clean complete"

# Install the executable (optional)
install: $(TARGET)
	cp $(TARGET) /usr/local/bin/
	@echo "Installed: $(TARGET)"

# Help target to show available targets
help:
	@echo "Available targets:"
	@echo "  all     - Build the program (default)"
	@echo "  clean   - Remove build artifacts"
	@echo "  install - Install the executable to /usr/local/bin"
	@echo "  help    - Show this help message"