

MEMORY 
{
  FLASH (rx)  : ORIGIN = 0x08000000, LENGTH = 64K
  RAM   (xrw) : ORIGIN = 0x20000000, LENGTH = 20K
}

SECTIONS 
{ /* Vector table must be at start of flash */
    .isr_vector :
    {
        . = ALIGN(4);
        KEEP(*(.isr_vector)) 
        . = ALIGN(4);
    }>FLASH

    .text :
    {   . = ALIGN(4) ;
          *(.text)
          *(.text*)
        . = ALIGN(4) ;
        _etext = . ;
    }>FLASH

    .rodata 
    {   . = ALIGN(4) ;
        *(.rodata) ;
        *(.rodata*) ;
        . = ALIGN(4) ;

    }>FLASH

    _sidata = LOADADDR(.data);

    .data
    {   _sdata = . ;
        . = ALIGN(4) ;
        *(.data) 
        *(.data*) 
        . = ALIGN(4) ;
        _edata = . ;

    }>RAM AT>FLASH





}