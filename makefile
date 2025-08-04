CC=gcc
CFLAGS=-I. -g -w -pthread -lm
DEPS= hash.h
OBJ = passwordgen.o hashset.o
%.o: %.c 
	$(CC) -c -o $@ $< $(CFLAGS)
passgenerator: $(OBJ)
	$(CC) -o $@ $^ $(CFLAGS)