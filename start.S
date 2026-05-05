.syntax unified
.cpu cortex-m4
.thumb

.global vtable
.global __hard_reset__

.type vtable, %object
.type __hard_reset__, %function

vtable:
    .word __stack_start          @ Початкова адреса стеку
    .word __hard_reset__+1       @ Адреса обробника скидання
.size vtable, .-vtable

__hard_reset__:
    ldr r0, =__stack_start       @ Ініціалізація стеку
    mov sp, r0
    bl lab1                      @ Викликаємо функцію lab1
_loop:
    b _loop                      @ Нескінченний цикл
.size __hard_reset__, .-__hard_reset__
