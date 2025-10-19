    DIM grid(64)
    DIM new(64)

    DEFINE SPRITE 0,16,block_sprites

    FOR i = 0 TO 63
        grid(i) = 0
    NEXT i

    grid(1) = 1      ' Row 0, Col 1
    grid(10) = 1     ' Row 1, Col 2
    grid(16) = 1     ' Row 2, Col 0
    grid(17) = 1     ' Row 2, Col 1
    grid(18) = 1     ' Row 2, Col 2

main_loop:
    FOR i = 0 TO 15
        WAIT
    NEXT i

    FOR i = 0 TO 7
        FOR j = 0 TO 7
            spriteIndex = i*8 + j
            x = j*8
            y = i*16

            IF grid(i*8 + j) = 0 THEN
                SPRITE spriteIndex, y, x, 0
            ELSE
                SPRITE spriteIndex, y, x, 16
            END IF
        NEXT j
    NEXT i

    FOR i = 0 TO 7
        FOR j = 0 TO 7
            neighbors = 0
            FOR dr = -1 TO 1
                FOR dc = -1 TO 1
                    IF dr <> 0 OR dc <> 0 THEN
                        ni = i + dr
                        nj = j + dc
                        IF ni >= 0 AND ni < 8 AND nj >= 0 AND nj < 8 THEN
                            neighbors = neighbors + grid(ni*8 + nj)
                        END IF
                    END IF
                NEXT dc
            NEXT dr

            idx = i*8 + j
            IF grid(idx) = 1 THEN
                IF neighbors < 2 OR neighbors > 3 THEN
                    new(idx) = 0
                ELSE
                    new(idx) = 1
                END IF
            ELSE
                IF neighbors = 3 THEN
                    new(idx) = 1
                ELSE
                    new(idx) = 0
                END IF
            END IF

        NEXT j
    NEXT i

    FOR i = 0 TO 63
        grid(i) = new(i)
    NEXT i

    GOTO main_loop

block_sprites:
    BITMAP "F000F000F000F000"
    BITMAP "0F000F000F000F00"
    BITMAP "00F000F000F000F0"
    BITMAP "000F000F000F000F"
    BITMAP "F000F000F000F000"
    BITMAP "0F000F000F000F00"
    BITMAP "00F000F000F000F0"
    BITMAP "000F000F000F000F"
    BITMAP "F000F000F000F000"
    BITMAP "0F000F000F000F00"
    BITMAP "00F000F000F000F0"
    BITMAP "000F000F000F000F"
    BITMAP "F000F000F000F000"
    BITMAP "0F000F000F000F00"
    BITMAP "00F000F000F000F0"
    BITMAP "000F000F000F000F"

    BITMAP "00000FF000000000"
    BITMAP "0000F000F0000000"
    BITMAP "000F00000F000000"
    BITMAP "00F0000000F00000"
    BITMAP "0F000000000F0000"
    BITMAP "0F000000000F0000"
    BITMAP "0F000000000F0000"
    BITMAP "0F000000000F0000"
    BITMAP "0F000000000F0000"
    BITMAP "0F000000000F0000"
    BITMAP "00F0000000F00000"
    BITMAP "000F00000F000000"
    BITMAP "0000F000F0000000"
    BITMAP "00000FF000000000"
    BITMAP "0000000000000000"
    BITMAP "0000000000000000"
