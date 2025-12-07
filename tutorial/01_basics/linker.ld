ENTRY(_vectors)


MEMORY
{
FLASH (rx) : ORIGIN = 0x00000000, LENGTH = 0x00100000
RAM (rwx) : ORIGIN = 0x20000000, LENGTH = 0x00040000
}


SECTIONS
{
. = ORIGIN(FLASH);


.vectors :
{
KEEP(*(.vectors))
} > FLASH


.startup :
{
KEEP(*(.startup))
} > FLASH


.init : { KEEP(*(.init)) } > FLASH
.fini : { KEEP(*(.fini)) } > FLASH


.text :
{
__text_start__ = .;
*(.text*)
*(.rodata*)
__etext = .;
} > FLASH


.data : AT(__etext)
{
__data_start__ = .;
*(.data*)
__data_end__ = .;
} > RAM


.bss (NOLOAD) :
{
__bss_start__ = .;
*(.bss*)
*(COMMON)
__bss_end__ = .;
} > RAM


end = .;
__end__ = .;
}
