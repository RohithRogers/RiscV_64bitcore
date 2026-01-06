ENTRY(_start)

SECTIONS
{
    /* --------------------------
     * Instruction memory
     * -------------------------- */
    . = 0x00000000;

    .text : ALIGN(4)
    {
        *(.text.startup)
        *(.text*)
        *(.rodata*)
    }

    /* --------------------------
     * Data memory
     * -------------------------- */
    . = ALIGN(8);

    .data : ALIGN(8)
    {
        *(.data*)
    }

    .bss : ALIGN(8)
    {
        *(.bss*)
        *(COMMON)
    }
}
