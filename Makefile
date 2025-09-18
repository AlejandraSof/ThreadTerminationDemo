# Thread Termination Demo Makefile
# Author: Generated for ThreadTerminationDemo project

# Compiler and flags
CC = gcc
CFLAGS = -Wall -Wextra -std=c99 -g
PTHREAD_FLAGS = -lpthread
TARGET = thread_demo
SOURCE = asynchronous_thread_termination.c

# Default target
all: $(TARGET)

# Build the executable
$(TARGET): $(SOURCE)
	@echo "Compiling pthread threading demonstration..."
	$(CC) $(CFLAGS) -o $(TARGET) $(SOURCE) $(PTHREAD_FLAGS)
	@echo "Build successful! Executable: $(TARGET)"

# Run the threading demo
run: $(TARGET)
	@echo "Running thread termination demonstration..."
	@echo "============================================"
	./$(TARGET)

# Clean build artifacts
clean:
	@echo "Cleaning build artifacts..."
	rm -f $(TARGET)
	@echo "Clean complete."

# Debug build with extra debugging symbols
debug: CFLAGS += -DDEBUG -O0
debug: $(TARGET)
	@echo "Debug build complete."

# Release build with optimizations
release: CFLAGS += -O2 -DNDEBUG
release: clean $(TARGET)
	@echo "Release build complete."

# Check for memory leaks (requires valgrind)
valgrind: $(TARGET)
	@echo "Running valgrind memory check..."
	valgrind --leak-check=full --show-leak-kinds=all ./$(TARGET)

# Test with different thread scenarios
test-multiple: $(TARGET)
	@echo "Running multiple test iterations..."
	@for i in 1 2 3; do \
		echo "=== Test Run $$i ==="; \
		./$(TARGET); \
		echo ""; \
		sleep 1; \
	done

# Show help
help:
	@echo "Thread Termination Demo Makefile"
	@echo "================================="
	@echo "Available targets:"
	@echo "  all          - Build the program (default)"
	@echo "  run          - Build and run the threading demo"
	@echo "  clean        - Remove build artifacts"
	@echo "  debug        - Build with debugging symbols"
	@echo "  release      - Build optimized release version"
	@echo "  valgrind     - Run with memory leak detection"
	@echo "  test-multiple- Run multiple test iterations"
	@echo "  help         - Show this help message"
	@echo ""
	@echo "Usage examples:"
	@echo "  make            # Build the program"
	@echo "  make run        # Build and run demo"
	@echo "  make clean      # Clean build files"
	@echo "  make debug      # Build debug version"
	@echo ""
	@echo "Note: This program requires pthread library support."
	@echo "      Ensure your system has POSIX thread support."

# Phony targets
.PHONY: all run clean debug release valgrind test-multiple help
