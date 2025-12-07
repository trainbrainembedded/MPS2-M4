CC = arm-none-eabi-gcc
AS = arm-none-eabi-as
OBJCOPY = arm-none-eabi-objcopy

CFLAGS = -mcpu=cortex-m4 -mthumb -g -O0 -ffreestanding -Wall
LDFLAGS = -T linker.ld

all: main.elf main.bin

startup.o: startup_mps2.s
	$(AS) -mcpu=cortex-m4 -mthumb startup_mps2.s -o startup.o

main.o: main.c
	$(CC) $(CFLAGS) -c main.c -o main.o

system.o: system_mps2.c
	$(CC) $(CFLAGS) -c system_mps2.c -o system.o


main.elf: startup.o main.o system.o
	$(CC) -mcpu=cortex-m4 -mthumb \
        -nostdlib -nostartfiles -ffreestanding \
        startup.o main.o system.o \
        $(LDFLAGS) -o main.elf -lgcc

main.bin: main.elf
	$(OBJCOPY) -O binary main.elf main.bin

qemu:
	../../qemu/build/qemu-system-arm -machine mps2-an386 -cpu cortex-m4 -kernel main.elf -nographic -gdb tcp::1234

gdb:
	gdb-multiarch main.elf -ex "target remote localhost:1234"

clean:
	rm -f *.o *.elf *.bin

.PHONY: all qemu gdb clean

