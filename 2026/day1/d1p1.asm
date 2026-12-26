.include "../../header.asm"

title:
   .db "2026 d1p1",0

main:
    bcall(_clrscrf)
    bcall(_homeup)
    ld hl, title
    bcall(_puts)
    bcall(_newline)

    ; For debugging:
    ld hl, actual_beginning
    bcall(_disphl)
    bcall(_newline)
    bcall(_getkey) ; Pause

    actual_beginning:

    xor a
    ld bc, 1000
    ld hl, counters
    call mem_set_big

    ld hl, input
    count_loop:
        call parse_u16
        inc hl
        push hl

        ld hl, counters
        add hl, de
        inc (hl)
        pop hl

        xor a
        or (hl)
        jr nz, count_loop

    ld hl, top3
    xor a
    ld b, 12
    call mem_set

    ld hl, 1000
    rank_loop:
        dec hl
        push hl

        ld de, counters
        add hl, de

        ld a, (hl)
        ld (top3), a

        pop hl
        push hl
        ld (top3 + 1), hl

        ld a, 3
        ld hl, top3
        ld de, 4
        ld bc, cmp_bytes
        call ssort

        pop hl
        xor a
        or h
        or l
        jr nz, rank_loop

    ld hl, (top3 + 4)
    bcall(_disphl)
    ld hl, (top3 + 7)
    bcall(_disphl)
    ld hl, (top3 + 10)
    bcall(_disphl)

    bcall(_getkey) ; Pause
    ret

cmp_bytes:
    ex de, hl
    ld a, (de)
    cp (hl)
    ret

.include "../../util/parse_u16.asm"
.include "../../util/ssort.asm"

.include "../../util/mem/set.asm"
.include "../../util/mem/set_big.asm"
.include "../../util/mem/swap.asm"

counters:
    .block 1000 ; Assume no count is above 255

; 4 rows, each row: 8 bit count, 16 bit key
top3:
    .block 12

input:
    .incbin "aoc-input/2026/day1/ex1"
    .db 0
