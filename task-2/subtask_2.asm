; subtask 2 - bsearch

section .text
    global binary_search
    ;; no extern functions allowed

binary_search:
    ;; create the new stack frame
    enter 0, 0

    ;; save the preserved registers

    ;; recursive bsearch implementation goes here

    ;; restore the preserved registers

    ; incarc registrele in stiva
    push ebx
    push edi
    push esi

    ; edi = start
    mov edi, [esp + 20]
    ; esi = end
    mov esi, [esp + 24]
    ; eax = -1, valoare default daca nu este gasita
    mov eax, -1

search_loop:
    ; compar start cu end
    cmp edi, esi
    ; daca start > end, iesi din loop
    jg end_search
    ; ebx = start
    mov ebx, edi
    ; ebx = start + end
    add ebx, esi
    ; ebx = (start + end)/2
    shr ebx, 1

    ; compara needle cu buff[ebx]
    cmp edx, [ecx + ebx * 4]
    ; daca buff[mid] == needle, elementul a fost gasit
    je found
    ; daca buff[mid] < needle, cauta in partea dreapta
    jg go_right
    ; daca buff[mid] > needle, cauta in partea stanga
    jl go_left

go_left:
    ; end = mid - 1
    mov esi, ebx
    dec esi
    ; incarc noile valori pe stiva
    push esi
    push edi
    ; apelez functia
    call binary_search
    ; restaurez stiva
    pop edi
    pop esi
    ; ies din loop
    jmp end_search

go_right:
    ; start = mid + 1
    mov edi, ebx
    ; incrementare start
    add edi, 1
    ; incarc noile valori pe stiva
    push esi
    push edi
    ; apelez functia
    call binary_search
    ; restaurez stiva
    pop edi
    pop esi
    ; ies din loop
    jmp end_search

found:
    ; salvez pozitia in eax
    mov eax, ebx

end_search:
    ; restaurez registrele din stiva
    pop esi
    pop edi
    pop ebx
    leave
    ret
