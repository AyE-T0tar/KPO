.586
.model flat, stdcall
includelib kernel32.lib 
includelib user32.lib

ExitProcess proto :dword
MessageBoxA proto :dword, :dword, :dword, :dword

.STACK 4096 

.CONST ;сегмент констант

.data
    output db 'Результат сложения = 0',0
    caption db 'asm02 - Результат',0

.code
main PROC 
START:
    ; Сложение 3 + 4 = 7
    mov eax, 3
    add eax, 4
    
    ; Преобразуем результат в символ
    add al, '0'
    mov [output + 21], al
    
    
    push 0                  ; MB_OK
    push offset caption     ; Заголовок окна
    push offset output      ; Текст сообщения
    push 0                  ; hWnd (NULL - нет родительского окна)
    call MessageBoxA
    
    push -1
    call ExitProcess

main ENDP 

end main 