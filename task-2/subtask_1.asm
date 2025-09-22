; subtask 1 - qsort

section .text
    global quick_sort
    ;; no extern functions allowed

quick_sort:
    ;; create the new stack frame
    enter 0, 0

    ;; save the preserved registers

    ;; recursive qsort implementation goes here

    ;; restore the preserved registers
    push ebx
    push edi
    push esi

    ; edi = pointer la array
    mov edi, [esp + 20]
    ; eax = index pt pivotul temorar
    mov eax, [esp + 24]
    ; ecx = array index
    mov ecx, [esp + 24]
    ; edx = end
    mov edx, [esp + 28]

find_pivot:
    ; ebx = elementul de la indexul ecx
    mov ebx, [edi + 4 * ecx]
    ; comparare ebx cu elementul de la indexul edx
    cmp ebx, [edi + 4 * edx]
    jl swap_elements

pivot_loop:
    ; incrementez ecx
    add ecx, 1
    ; compar ecx cu edx
    cmp ecx, edx
    ; daca ecx < edx, sar la find_pivot
    jl find_pivot
    ; altfel, sar la pivot_end
    jmp pivot_end

swap_elements:
    ; esi = elementul de la indexul eax
    mov esi, [edi + 4 * eax]
    ; schimb elementul de la indexul eax cu ebx
    mov [edi + 4 * eax], ebx
    ; schimb elementul de la indexul ecx cu esi
    mov [edi + 4 * ecx], esi
    ; incrementez eax
    add eax, 1
    ; ma intorc la pivot_loop
    jmp pivot_loop

pivot_end:
    ; ebx = elementul de la indexul edx
    mov ebx, [edi + 4 * edx]
    ; esi = elementul de la indexul eax
    mov esi, [edi + 4 * eax]
    ; schimb elementul de la indexul eax cu ebx
    mov [edi + 4 * eax], ebx
    ; schimb elementul de la indexul edx cu esi
    mov [edi + 4 * edx], esi

    ; ebx = start
    mov ebx, [esp + 24]
    ; compar eax cu ebx
    cmp eax, ebx
    ; daca eax este egal cu ebx, sar la skip_left
    je skip_left

    ; salvez stiva
    push edx
    dec eax
    push eax
    push ebx
    push edi
    ; apelez quick_sort
    call quick_sort
    ; eliberez stiva
    add esp, 12
    ; incrementez eax
    add eax, 1
    ; restaurez edx din stiva
    pop edx

skip_left:
    ; compar eax cu edx
    cmp eax, edx
    ; daca eax >= edx, sar la end_sort
    jge end_sort

    ; incrementez eax
    add eax, 1
    ; salvez stiva
    push edx
    push eax
    push edi
    ; apelez quick_sort
    call quick_sort
    ; eliberez stiva
    add esp, 12

end_sort:
    ; restaurez registrele
    pop esi
    pop edi
    pop ebx
    leave
    ret