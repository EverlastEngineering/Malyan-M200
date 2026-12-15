ENTRY(Reset_Handler)

MEMORY
{
    FLASH (rx)      : ORIGIN = 0x08002000, LENGTH = 0x1DC00
    RAM (xrw)       : ORIGIN = 0x20000418, LENGTH = 0x3BE8
    EEPROM (r)      : ORIGIN = 0x0801FC00, LENGTH = 0x400
}

_estack = ORIGIN(RAM) + LENGTH(RAM);
__StackLimit = _estack - 0x800;
__HeapLimit = __StackLimit;

MAGIC = 0x20000400;
HWVER = 0x20000410;
MACHINE_TYPE = 0x08001000;
HW_VER = 0x08001008;
eeprom = ORIGIN(EEPROM);

SECTIONS
{
    .isr_vector :
    {
        . = ALIGN(4);
        KEEP(*(.isr_vector))
        . = ALIGN(4);
    } > FLASH

    .text :
    {
        . = ALIGN(4);
        *(.text)
        *(.text*)
        *(.rodata)
        *(.rodata*)
        . = ALIGN(4);
    } > FLASH

    .ARM.extab :
    {
        *(.ARM.extab* .gnu.linkonce.armextab.*)
    } > FLASH

    .ARM.exidx :
    {
        __exidx_start = .;
        *(.ARM.exidx*)
        __exidx_end = .;
    } > FLASH

    .preinit_array :
    {
        PROVIDE_HIDDEN(__preinit_array_start = .);
        KEEP(*(.preinit_array*))
        PROVIDE_HIDDEN(__preinit_array_end = .);
    } > FLASH

    .init_array :
    {
        PROVIDE_HIDDEN(__init_array_start = .);
        KEEP(*(SORT(.init_array.*)))
        KEEP(*(.init_array*))
        PROVIDE_HIDDEN(__init_array_end = .);
    } > FLASH

    .fini_array :
    {
        PROVIDE_HIDDEN(__fini_array_start = .);
        KEEP(*(SORT(.fini_array.*)))
        KEEP(*(.fini_array*))
        PROVIDE_HIDDEN(__fini_array_end = .);
    } > FLASH

    _sidata = LOADADDR(.data);
    .data :
    {
        . = ALIGN(4);
        _sdata = .;
        *(.data)
        *(.data*)
        . = ALIGN(4);
        _edata = .;
    } > RAM AT > FLASH

    .bss (NOLOAD) :
    {
        . = ALIGN(4);
        _sbss = .;
        *(.bss)
        *(.bss*)
        *(COMMON)
        . = ALIGN(4);
        _ebss = .;
    } > RAM

    _end = .;
    end = .;

    /DISCARD/ :
    {
        *(.note*)
    }
}

ASSERT(ADDR(.isr_vector) == 0x08002000, "Application vector table moved")
ASSERT(_end <= __HeapLimit - 0x800, "RAM overflow: less than 2 KiB heap remains")
