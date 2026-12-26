.ifndef mem_set_big_inc
.define mem_set_big_inc

.include "set.asm"

; hl: pointer to memory
; a:  byte value to set memory to
; bc: number of bytes
; destroys:
; hl = points to first byte after zerod memory
; bc
; de
; time:
;
mem_set_big:
    push bc
    ld b, c
    call mem_set
    pop bc
    ld c, 255
    djnz mem_set_big
    ret

.endif
