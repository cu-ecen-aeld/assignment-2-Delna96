# Makefile for Assignment 2

CC = gcc           # native compiler
CFLAGS = -Wall -Werror
SRC = finder-app/writer.c
TARGET = writer

# Default target
all: $(TARGET)

$(TARGET): $(SRC)
	$(CROSS_COMPILE)$(CC) $(CFLAGS) $(SRC) -o $(TARGET)

# Clean target
clean:
	rm -f $(TARGET) *.o


