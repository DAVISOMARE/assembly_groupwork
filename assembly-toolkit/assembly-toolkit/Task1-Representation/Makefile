NASM = nasm
LD = ld
ASMFLAGS = -f elf64

PROGRAMS = hello data_repr

all: $(PROGRAMS)

hello: hello.o
	$(LD) hello.o -o hello

hello.o: hello.asm
	$(NASM) $(ASMFLAGS) hello.asm -o hello.o

data_repr: data_repr.o
	$(LD) data_repr.o -o data_repr

data_repr.o: data_repr.asm
	$(NASM) $(ASMFLAGS) data_repr.asm -o data_repr.o

clean:
	rm -f *.o $(PROGRAMS)

run: all
	./hello
	./data_repr
