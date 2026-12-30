CC = gcc
CFLAGS = -g -Wall -std=c99
GLIB_FLAGS = $(shell pkg-config --cflags glib-2.0)
LIBS = $(shell pkg-config --libs glib-2.0)

list_errors: list_errors.c
	$(CC) -o $@ $^ $(CFLAGS)

list_errors_soln: list_errors_soln.c
	$(CC) -o $@ $^ $(CFLAGS) $(GLIB_FLAGS) $(LIBS)

word_count: word_count.c
	$(CC) -o $@ $^ $(CFLAGS) $(GLIB_FLAGS) $(LIBS)

word_count_soln: word_count_soln.c
	$(CC) -o $@ $^ $(CFLAGS) $(GLIB_FLAGS) $(LIBS)
