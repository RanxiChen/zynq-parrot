ENTRY(_start)
PHDRS {
    text PT_LOAD FLAGS(5);
    data PT_LOAD FLAGS(6);
}
SECTIONS {
    . = 0x10000;
    .text : { *(.text*) } :text
    . = DEFINED(sparse) ? 0x40200000 : 0x200000;
    .data : { *(.data*) } :data
    .bss : { *(.bss*) } :data
}
