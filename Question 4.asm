; Goal: Generate decimal 0790 using logical instructions
; BCD representation: 07 | 90

        ORG 0000H

; -------- Build BCD 07 --------
        CLR A              ; A = 00H

        ORL A, #04H        ; 0000 0100
        ORL A, #02H        ; 0000 0110
        ORL A, #01H        ; 0000 0111  -> 07 (BCD)

        MOV R0, A          ; Store 07 in R0

; -------- Build BCD 90 --------
        CLR A              ; A = 00H

        ORL A, #80H        ; 1000 0000
        ORL A, #10H        ; 1001 0000  -> 90 (BCD)

; -------- End of Program --------
        NOP                ; Final:
                            ; R0 = 07 (BCD)
                            ; A  = 90 (BCD)
        END
