.global lab1
.syntax unified
.cpu cortex-m4
.thumb

.type lab1, %function
.type factorial, %function

@ Варіант 2: (a & b) >> c + c!
@ a = 12 (0b1100), b = 10 (0b1010), c = 2
@ a & b = 0b1000 = 8
@ 8 >> 2 = 2
@ c! = 2! = 2
@ результат = 2 + 2 = 4

#define A #12
#define B #10
#define C #2

lab1:
    push {lr}               @ Зберігаємо адресу повернення

    mov r0, A               @ r0 = a = 12
    mov r1, B               @ r1 = b = 10
    mov r2, C               @ r2 = c = 2

    @ Крок 1: a & b
    and r3, r0, r1          @ r3 = a & b = 12 & 10 = 8

    @ Крок 2: (a & b) >> c
    lsr r3, r3, r2          @ r3 = 8 >> 2 = 2

    @ Крок 3: c! (факторіал c=2)
    bl factorial            @ результат в r0

    @ Крок 4: результат
    add r4, r3, r0          @ r4 = 2 + 2 = 4

    pop {pc}

factorial:
    push {r1, r2, lr}
    mov r0, #1
    mov r1, r2

fact_loop:
    cmp r1, #1
    ble fact_done
    mul r0, r0, r1
    sub r1, r1, #1
    b fact_loop

fact_done:
    pop {r1, r2, pc}
