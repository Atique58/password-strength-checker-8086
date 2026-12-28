# Password Strength Checker (8086 Assembly)

A simple password strength checker written in 16-bit x86 Assembly (NASM).
It runs as a DOS `.COM` program.

## Features
- Takes a password from the user (up to 49 characters)
- Counts letters, numbers and special symbols
- Shows the password strength

## Strength Rules
| Strength | Condition |
|----------|-----------|
| Weak | Less than 8 characters |
| Moderate | 8 or more characters, but letters, numbers or symbols are missing |
| Strong | 8 or more characters with letters, numbers and symbols |

## Requirements
- NASM
- DOSBox

## How to Run
Assemble the code:
```
nasm -f bin password.asm -o password.com
```
Then run it in DOSBox:
```
password.com
```

## Example
```
Enter a string: Hello@123
Letters: 5
Numbers: 3
Special Symbols: 1
Password Strength:
Strong Password
```

## Concepts Used
- DOS interrupts (INT 21H)
- Buffered string input
- Loops and conditional jumps
- ASCII comparison
- Subroutine for printing numbers
