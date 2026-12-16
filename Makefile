CFLAGS := -std=c99 -O2 -Iincludes -Wall -msse2 -mavx2 -lm
CPPFLAGS := -std=c++17 -O2 -Iincludes -Wall
CC := gcc

all: test_comp.exe test_distort.exe test_flanger.exe test_norm.exe test_level.exe

miniaudio.o:
	$(CC) -c miniaudio.c $(CFLAGS) -o miniaudio.o

test_comp.exe: miniaudio.o
	$(CC) -c ma_comp.c $(CFLAGS) -o ma_comp.o
	$(CC) test_comp.c miniaudio.o ma_comp.o $(CFLAGS) -o test_comp.exe

test_distort.exe: miniaudio.o
	$(CC) -c ma_distort.c $(CFLAGS) -o ma_distort.o
	$(CC) test_distort.c miniaudio.o ma_distort.o $(CFLAGS) -o test_distort.exe

test_flanger.exe: miniaudio.o
	$(CC) -c ma_flanger.c $(CFLAGS) -o ma_flanger.o
	$(CC) test_flanger.c miniaudio.o ma_flanger.o $(CFLAGS) -o test_flanger.exe

test_norm.exe: miniaudio.o
	$(CC) -c ma_normalize.c $(CFLAGS) -o ma_normalize.o
	$(CC) test_normalize.c miniaudio.o ma_normalize.o $(CFLAGS) -o test_norm.exe

test_repitch.exe: miniaudio.o
	$(CC) -c ma_repitch.c $(CFLAGS) -o ma_repitch.o
	$(CC) test_repitch.c miniaudio.o ma_repitch.o $(CFLAGS) -o test_repitch.exe

test_level.exe: miniaudio.o
	$(CC) -c ma_level_meter.c $(CFLAGS) -o ma_level_meter.o
	$(CC) test_level_meter.c miniaudio.o ma_level_meter.o $(CFLAGS) -o test_level.exe

test_level_node.exe: miniaudio.o test_level.exe
	interrogate -module level_node -c -oc level_node.I -od level_node.in level_node.h
	g++ level_node_igate.cxx $(CPPFLAGS) -o level_node.o
	g++ test_level_node.cxx $(CPPFLAGS) -o test_level_node.exe # NOTE this does not exist yet

clean:
	rm miniaudio.o
	rm ma_comp.o
	rm ma_distort.o
	rm ma_flanger.o
	rm ma_normalize.o
	rm ma_repitch.o
	rm ma_level_meter.o
	rm test_comp.exe
	rm test_distort.exe
	rm test_flanger.exe
	rm test_norm.exe
	rm test_repitch.exe
	rm test_level.exe