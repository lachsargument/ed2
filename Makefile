.POSIX:

CC	= cc
CFLAGS	= -std=c11 -Wall -Wextra -O2 -Iinclude

PROG	= ed2
SRCS	= src/main.c
OBJS	= $(SRCS:.c=.o)

all: $(PROG)

$(PROG): $(OBJS)
	$(CC) $(CFLAGS) -o $@ $(OBJS)

.SUFFIXES:
.SUFFIXES: .c .o

.c.o:
	$(CC) $(CFLAGS) -c $< -o $@

clean:
	rm -f $(PROG) $(OBJS)

.PHONY: all clean
