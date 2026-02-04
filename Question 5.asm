ORG 0000H 

        ; Initialize pointers for in-place compaction
        MOV R0, #40H      ; R0 acts as the 'Source' scanning pointer
        MOV R1, #40H      ; R1 acts as the 'Destination' writing pointer

INSPECT_BYTE: 
        MOV A, R0         
        CJNE A, #60H, PROCESS_DATA 
        SJMP CLEAR_TAIL   ; Jump once the scan reaches the 60H boundary

PROCESS_DATA: 
        MOV A, @R0        ; Access data using indirect addressing via R0

        ; Check if the current event code is invalid (FFH)
        CJNE A, #0FFH, KEEP_VALUE 
        INC R0            ; Increment source pointer to skip the FFH entry
        SJMP INSPECT_BYTE 

KEEP_VALUE: 
        MOV @R1, A        ; Transfer valid data to the destination pointer location
        INC R1            ; Step forward the write pointer
        INC R0            ; Step forward the source pointer
        SJMP INSPECT_BYTE 

; ---------- Padding the remaining range with null values ---------- 
CLEAR_TAIL: 
        MOV A, R1 
        CJNE A, #60H, APPLY_ZERO 
        SJMP FINISH 

APPLY_ZERO: 
        MOV @R1, #00H     ; Overwrite the remaining memory with 00H
        INC R1            ; Advance destination pointer to next slot
        SJMP CLEAR_TAIL 

FINISH: 
        NOP 
        END