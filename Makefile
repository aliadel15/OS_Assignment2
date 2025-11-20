
CC = gcc
all: newprocess linked_prog simpleprog


newprocess: newprocess.c
	$(CC) newprocess.c -o newprocess


linked_prog: file1.c file2.c
	$(CC) file1.c file2.c -o linked_prog


simpleprog: simpleprog.c
	$(CC) simpleprog.c -o simpleprog

run: all
	./newprocess
	./linked_prog
	./simpleprog

clean:
	rm -f newprocess linked_prog simpleprog