; Inputs: 
; RAM[10H] = 30H 
; RAM[30H] = 40H 
 
MOV R0, 10H       ; R0 = RAM[10H] = 30H 
MOV A, @R0        ; Indirect addressing ? RAM[20H] 
MOV 50H, A        ; Store output 
NOP 