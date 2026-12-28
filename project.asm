
BITS 16
ORG 100H

JMP START

; DATA SECTION

msg1 DB 'Enter a string: $'
msg2 DB 0DH,0AH,'Letters: $'
msg3 DB 0DH,0AH,'Numbers: $'
msg4 DB 0DH,0AH,'Special Symbols: $'
msg5 DB 0DH,0AH,'Password Strength: $'
weak_msg DB 0DH,0AH,'Weak Password$'
moderate_msg DB 0DH,0AH,'Moderate Password$'
strong_msg DB 0DH,0AH,'Strong Password$'


input DB 50,0,50 DUP(0)

letters DB 0
numbers DB 0
symbols DB 0

; CODE SECTION

START:

    MOV DX, msg1
    MOV AH, 09H
    INT 21H

    MOV DX, input
    MOV AH, 0AH
    INT 21H


    MOV SI, input+2

    MOV CL, [input+1]
    MOV CH, 0

    JCXZ DONE_CHECK

CHECK_CHAR:

    MOV AL, [SI]

    ; Check uppercase letters

    CMP AL, 'A'
    JB CHECK_LOWER

    CMP AL, 'Z'
    JBE IS_LETTER

CHECK_LOWER:

    ; Check lowercase letters

    CMP AL, 'a'
    JB CHECK_DIGIT

    CMP AL, 'z'
    JBE IS_LETTER

CHECK_DIGIT:
    ; Check numbers

    CMP AL, '0'
    JB IS_SYMBOL

    CMP AL, '9'
    JBE IS_NUMBER

IS_SYMBOL:

    INC BYTE [symbols]
    JMP NEXT_CHAR

IS_LETTER:

    INC BYTE [letters]
    JMP NEXT_CHAR

IS_NUMBER:

    INC BYTE [numbers]

NEXT_CHAR:

    INC SI
    LOOP CHECK_CHAR

DONE_CHECK:

    MOV DX, msg2
    MOV AH, 09H
    INT 21H

    MOV AL, [letters]
    CALL PRINT_NUM

    ; Display Numbers message
    MOV DX, msg3
    MOV AH, 09H
    INT 21H

    ; Display Numbers count
    MOV AL, [numbers]
    CALL PRINT_NUM

    ; Display Special Symbols message
    MOV DX, msg4
    MOV AH, 09H
        INT 21H

    ; Display Special Symbols count
    MOV AL, [symbols]
    CALL PRINT_NUM

    

        ; Display Password Strength heading
    MOV DX, msg5
    MOV AH, 09H
    INT 21H

    ; Check password length
    MOV AL, [input+1]
    CMP AL, 8
    JB WEAK

    ; Check whether letters exist
    CMP BYTE [letters], 0
    JE MODERATE

    ; Check whether numbers exist
    CMP BYTE [numbers], 0
    JE MODERATE

    ; Check whether special symbols exist
    CMP BYTE [symbols], 0
    JE MODERATE

    ; All conditions satisfied
    JMP STRONG


WEAK:

    MOV DX, weak_msg
    MOV AH, 09H
    INT 21H
    JMP EXIT


MODERATE:

    MOV DX, moderate_msg
    MOV AH, 09H
    INT 21H
    JMP EXIT


STRONG:

    MOV DX, strong_msg
    MOV AH, 09H
    INT 21H


EXIT:

    MOV AH, 4CH
    INT 21H


PRINT_NUM:

    MOV AH, 0
    MOV BL, 10
    DIV BL

    MOV BH, AH

    CMP AL, 0
    JE PRINT_ONES

    ADD AL, 30H
    MOV DL, AL
    MOV AH, 02H
    INT 21H

PRINT_ONES:

    MOV DL, BH
    ADD DL, 30H
    MOV AH, 02H
    INT 21H

    RET