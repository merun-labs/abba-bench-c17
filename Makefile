CC ?= cc
CFLAGS ?= -O2 -std=c17 -Wall -Wextra -Werror -pthread
LDFLAGS ?= -lm -pthread

all: abba_bench

abba_bench: abba_bench.c
	$(CC) $(CFLAGS) abba_bench.c -o abba_bench $(LDFLAGS)

test: abba_bench
	./abba_bench

clean:
	rm -f abba_bench abba_bench.exe abba_bench.obj

.PHONY: all test clean
