CC		?= cc
CFLAGS	:= -std=c17 -Wall -Wextra -Iinclude -MMD -MP
LDFLAGS	:=
LDLIBS	:=

TARGET	:= build/ed2
SRCS	:= src/main.c
OBJS	:= $(SRCS:src/%.c=build/%.o)
DEPS	:= $(OBJS:.o=.d)

.PHONY: all clean

all: $(TARGET)

$(TARGET): $(OBJS)
	@mkdir -p $(dir $@)
	$(CC) $(LDFLAGS) $^ -o $@ $(LDLIBS)

build/%.o: src/%.c
	@mkdir -p $(dir $@)
	$(CC) $(CFLAGS) -c $< -o $@

clean:
	rm -rf build

-include $(DEPS)
