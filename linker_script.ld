ENTRY(Reset_Handler)                               //  we need to tell linker that this is the starting point of executable.

_estack =   ORIGIN(RAM) + LENGTH(RAM) ;           /* 0x20000000 + 20*1024 store intial potion of stack */

MEMORY 
{
  FLASH (rx)  : ORIGIN = 0x08000000, LENGTH = 64K       //r-read x-executable w-write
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

    .rodata :
    {   . = ALIGN(4) ;
        *(.rodata) 
        *(.rodata*) 
        . = ALIGN(4) ;

    }>FLASH

    _sidata = LOADADDR(.data);

    .data :
    {  
        . = ALIGN(4) ;
         _sdata = . ;
        *(.data) 
        *(.data*) 
        . = ALIGN(4) ;
        _edata = . ;

    }>RAM AT>FLASH

   .bss :
   {  
      . = ALIGN(4) ;
      _sbss = . ;
      *(.bss)
      *(.bss*)
      *(COMMON)
      . = ALIGN(4) ;
     _ebss = . ;

   }>RAM




}