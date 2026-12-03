.POSIX:

CC	= cc
CFLAGS	= -Wall -Wextra -O2
STD	= -std=c11 -pedantic
DEFS	= -D_POSIX_C_SOURCE=200809L
INCS	= -Iinclude
LDFLAGS	=

PROG	= ed2
SRCS	= src/main.c
OBJS	= $(SRCS:.c=.o)

all: $(PROG)

$(PROG): $(OBJS)
	$(CC) $(LDFLAGS) -o $@ $(OBJS)

$(OBJS): include/types.h

.SUFFIXES:
.SUFFIXES: .c .o

.c.o:
	$(CC) $(STD) $(DEFS) $(INCS) $(CPPFLAGS) $(CFLAGS) -c $< -o $@

clean:
	rm -f $(PROG) $(OBJS)

.PHONY: all clean
