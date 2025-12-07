.syntax unified
.cpu cortex-m4
.thumb


.section .vectors, "a", %progbits
.align 2
.global _vectors
.global Reset_Handler


_vectors:
.word 0x2003fff0 /* Initial SP (must be inside RAM region in linker.ld) */
.word Reset_Handler
.word NMI_Handler
.word HardFault_Handler
.word Default_Handler /* MemManage */
.word Default_Handler /* BusFault */
.word Default_Handler /* UsageFault */
.word 0
.word 0
.word 0
.word 0
.word Default_Handler /* SVCall */
.word Default_Handler /* DebugMon */
.word 0
.word Default_Handler /* PendSV */
.word Default_Handler /* SysTick */


.size _vectors, . - _vectors


.section .startup,"ax",%progbits
.thumb_func
Reset_Handler:
/* Copy .data from flash to RAM */
ldr r0, =__etext
ldr r1, =__data_start__
ldr r2, =__data_end__


1:
cmp r1, r2
bge 2f
ldr r3, [r0], #4
str r3, [r1], #4
b 1b


2:
/* Zero .bss */
ldr r1, =__bss_start__
ldr r2, =__bss_end__
movs r3, #0


3:
cmp r1, r2
bge 4f
str r3, [r1], #4
b 3b


4:
/* Call SystemInit (weak stub) */
bl SystemInit


/* Call main */
bl main


5:
b 5b


/* Default handlers */
.weak NMI_Handler
.thumb_set NMI_Handler, Default_Handler


.weak HardFault_Handler
.thumb_set HardFault_Handler, Default_Handler


.weak Default_Handler
Default_Handler:
b .
