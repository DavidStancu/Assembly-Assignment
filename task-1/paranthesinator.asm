; Interpret as 32 bits code
[bits 32]

%include "../include/io.mac"

section .text
; int check_parantheses(char *str)
global check_parantheses
check_parantheses:
    push ebp
    mov ebp, esp

    ; sa-nceapa concursul
    ; aloc spatiu pe stiva pentru a stoca parantezele
    ; am alocat memorie in esp pentru a ma asigura ca am destul spatiu pe stiva
    sub esp, 1024
    ; pun adresa sirului in esi
    mov esi, [ebp+8]
    mov edi, esp

loop:
    ; citesc caracterul curent
    mov al, [esi]
    ; verific daca am ajuns la sfarsitul sirului
    cmp al, 0
    je end_check

    ; aici, verific daca caracterele sunt corespunzatoare: '(', '[' sau '{'
    ; daca sunt corespunzatoare, dau push in stiva
    cmp al, '('
    je push
    cmp al, '{'
    je push
    cmp al, '['
    je push

    ; aici, verific care tip de paranteze sunt, si, daca sunt corecte
    ; ma duc la functiile respective pentru a le scoate din stiva
    cmp al, ')'
    je pop_round
    cmp al, '}'
    je pop_curly
    cmp al, ']'
    je pop_square
    ;trec la urmatorul caracter
    jmp next_char

push:
    ; pun paranteza pe stiva
    mov [edi], al
    ; incrementez pointerul stivei
    add edi, 1
    ; trec la caracterul urmator
    jmp next_char

pop_round:
    ; verific daca stiva e goala
    cmp edi, esp
    ; daca da, merg la mismatch
    je mismatch
    ; decrementrz pointerul stivei
    sub edi, 1
    ; verific daca paranteza corespunzatoare este '('
    cmp byte [edi], '('
    ; daca nu, merg la mismatch
    jne mismatch
    ; trec la caracterul urmator
    jmp next_char

pop_curly:
    ; aceeasi situatie ca la pop_round
    cmp edi, esp
    je mismatch
    ; decrementez pointerul stivei
    sub edi, 1
    cmp byte [edi], '{'
    jne mismatch
    jmp next_char

pop_square:
    ; aceeasi situatiile ca la ultimele 2 functii
    cmp edi, esp
    je mismatch
    ; decrementez pointerul stivei
    sub edi, 1
    cmp byte [edi], '['
    jne mismatch
    jmp next_char

next_char:
    ; trec la urmatorul caracter
    add esi, 1
    ; ma intoarc la loop
    jmp loop

mismatch:
    ; setez rezultatul la 1
    mov eax, 1
    ; ma duc la incheierea programului
    jmp end_prog

end_check:
    ; verific daca stiva e goala
    cmp edi, esp
    ; daca nu, merg la mismatch
    jne mismatch
    ; daca este goala, setez rezultatul la 0
    mov eax, 0
    ; ma duc la incheierea programului
    jmp end_prog

end_prog:
    leave
    ret
