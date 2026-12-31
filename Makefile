# Makefile for Teeter Torture
#
# by Bill Kendrick
# bill@newbreedsoftware.com
# http://www.newbreedsoftware.com/teetertorture/
#
# August 9, 2005 - March 22, 2006

CFLAGS=-O2 -Wall $(SDL_CFLAGS)

SDL_CFLAGS=`sdl-config --cflags`
SDL_LIBS=`sdl-config --libs` -lSDL_mixer -lSDL_image

all:	teetertorture

clean:
	-rm -f teetertorture teetertorture.exe
	-rm -f obj/*.o

teetertorture:	obj/teetertorture.o
	$(CC) $(CFLAGS) obj/teetertorture.o -o teetertorture $(SDL_LIBS)

obj/teetertorture.o:	src/teetertorture.c
	$(CC) $(CFLAGS) src/teetertorture.c -c -o obj/teetertorture.o

