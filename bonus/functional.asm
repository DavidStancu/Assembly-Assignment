; Interpret as 64 bits code
[bits 64]

; nu uitati sa scrieti in feedback ca voiati
; assembly pe 64 de biti

section .text
global map
global reduce
map:
    ; look at these fancy registers
    push rbp
    mov rbp, rsp

    ; sa-nceapa turneu'
    mov r8, 0
    mov r9, rdi

loop:
    ; compar indexul care memoreaza numarul de loopuri cu dimensiunea arrayului
    cmp r8, rdx
    ; daca am ajuns la sfarsitul arrayului, ies din loop
    je end_loop

    ; obtin valoarea curenta din array
    mov rdi, [rsi + r8 * 8]
    ; apelez functia map
    call rcx
    ; stochez rezultatul in  destinatie
    mov [r9 + r8 * 8], rax

    ; incrementez indexul care memoreaza numarul de loopuri
    add r8, 1
    ; continui loopul
    jmp loop

end_loop:
    leave
    ret


; int reduce(int *dst, int *src, int n, int acc_init, int(*f)(int, int));
; int f(int acc, int curr_elem);
reduce:
    ; look at these fancy registers
    push rbp
    mov rbp, rsp

    ; sa-nceapa festivalu'
    mov r9, 0
    mov r11, rsi

loop_reduce:
    ; compar indexul care memoreaza numarul de loopuri cu dimensiunea arrayului
    cmp r9, rdx
    ; daca am ajuns la sfarsitul arrayului, ies din loop
    je end_loop_reduce

    ; mut acumulatorul curent in rdi
    mov rdi, rcx
    ; obtin valoarea curenta din array
    mov rsi, [r11 + r9 * 8]
    ; salvez valoarea rdx pe stiva
    push rdx
    ; apelez functia reduce
    call r8
    ; restaurez valoarea rdx de pe stiva
    pop rdx
    ; actualizez acumulatorul cu rezultatul functiei de reducere
    mov rcx, rax
    ; incrementez indexul care memoreaza numarul de loopuri
    add r9, 1
    ; continui loopul
    jmp loop_reduce

end_loop_reduce:
    leave
    ret

