# Makefile for compiling a C program

CC = gcc
CFLAGS = -Wall -g
TARGET = program
SOURCES = program.c

$(TARGET): $(SOURCES)
	$(CC) $(CFLAGS) -o $(TARGET) $(SOURCES)

clean:
	rm -f $(TARGET)

.PHONY: clean