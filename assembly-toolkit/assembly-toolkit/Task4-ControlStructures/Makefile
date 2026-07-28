NASM = nasm
LD = ld
ASMFLAGS = -f elf64
PROGRAMS = if_else while_loop do_while for_loop switch_case menu

all: $(PROGRAMS)

%: %.o
	$(LD) $< -o $@

%.o: %.asm
	$(NASM) $(ASMFLAGS) $< -o $@

run: all
	./if_else
	./while_loop
	./do_while
	./for_loop
	./switch_case
	printf "5\n" | ./menu

clean:
	rm -f *.o $(PROGRAMS)
