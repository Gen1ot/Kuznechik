# Makefile
# 04-Jan-15 Markku-Juhani O. Saarinen <mjos@iki.fi>

BIN	= xtest
OBJS	= main.o kuznechik_128bit.o
#OBJS	= main.o kuznechik_128bit_regs.o
#OBJS	= main.o kuznechik_128bit_base.o
#OBJS	= main.o kuznechik_128bit_withL.o
#OBJS	= main.o kuznechik_128bit_withLS.o
#OBJS	= main.o kuznechik_128bit_withLSTables.o

DIST	= kuznechik

CC	= gcc
CFLAGS	= -Wall -Ofast -march=native
LIBS	=
LDFLAGS	=
INCS	=

$(BIN): $(OBJS)
	$(CC) $(LDFLAGS) -o $(BIN) $(OBJS) $(LIBS)

.c.o:
	$(CC) $(CFLAGS) $(INCS) -c $< -o $@

clean:
	rm -rf $(DIST)-*.t?z $(OBJS) $(BIN) *~

dist:	clean
	cd ..; \
	tar cfvJ $(DIST)/$(DIST)-`date -u "+%Y%m%d%H%M00"`.txz $(DIST)/*
