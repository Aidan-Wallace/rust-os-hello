ENTRY(_start)

SECTIONS
{
    . = 1M;
    
    .boot :
    {
        KEEP(*(.limine_req_start))
        KEEP(*(.limine_req_end))
        KEEP(*(.limine_reqs))
    }

    .text :
    {
        *(.text)
    }

    .rodata :
    {
        *(.rodata)
    }

    .data :
    {
        *(.data)
    }

    .bss :
    {
        *(COMMON)
        *(.bss)
    }
}