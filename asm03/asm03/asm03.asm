.586P
.MODEL FLAT, STDCALL
includelib kernel32.lib
includelib user32.lib

ExitProcess PROTO :DWORD
MessageBoxA PROTO : DWORD, : DWORD, : DWORD, : DWORD
wsprintfA PROTO C :DWORD, :DWORD, :VARARG

.STACK 4096

.CONST
    szCaption DB "Результаты", 0
    szFormat DB "Сумма массива: %d, Ноль: %s", 0
    szYes DB "ДА", 0
    szNo DB "НЕТ", 0

.DATA
	myBytes BYTE 10h, 20h, 30h, 40h					; 1 байт
	myWords WORD 8Ah, 3Bh, 44h, 5Fh, 99h			; 2 байта
	myDoubles DWORD 1, 2, 3, 4, 5, 6				; 4 байта
	myPointer DWORD myDoubles						; 4 байта

	; Массив из 7 целых чисел для задания
	massive DWORD 1, 20, 9, 1, 50, 60, 10		; массив из 7 чисел
	sumOfElements DWORD 0							; сумма элементов массива
    szBuffer DB 256 DUP(0)                          ; буфер для форматирования строки
    foundZero DB 0                                  ; флаг найденного нуля

.CODE

main PROC
start: 
	;ЗАДАНИЕ 1
	mov ESI, OFFSET myWords
	mov AX, [ESI + 4] 
	mov BX, [ESI + 2]
	
	push AX
	push BX
	
	;ЗАДАНИЕ 2

	mov ESI, OFFSET massive
	mov ECX, lengthof massive						
	mov sumOfElements, 0                           
	mov foundZero, 0                               

	mov EBX, 1

CYCLE:
	mov EAX, [ESI]									
	add sumOfElements, EAX							

	cmp EAX, 0										
	jnz NOT_ZERO									

	mov EBX, 0										
	mov foundZero, 1                                

NOT_ZERO:
	add ESI, type massive							
	loop CYCLE										


	mov EAX, sumOfElements							
	

	mov EDX, OFFSET szNo							
	cmp foundZero, 1
	jne DISPLAY_RESULT
	mov EDX, OFFSET szYes							

DISPLAY_RESULT:
	INVOKE wsprintfA, OFFSET szBuffer, OFFSET szFormat, EAX, EDX
	INVOKE MessageBoxA, 0, OFFSET szBuffer, OFFSET szCaption, 0

	INVOKE ExitProcess, 0
	
main ENDP

end main