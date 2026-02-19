.586 ;система команд (процессор Pentium)
.MODEL flat, stdcall ; модель памяти, соглашение о вызовах
includelib kernel32.lib ;компоновщик, компоновать с kernel32.lib

ExitProcess PROTO :DWORD ;прототип функции
MessageBoxA PROTO :DWORD, :DWORD, :DWORD, :DWORD ;прототип функции

.STACK 4096 ;сегмент стека объемом 4096

.CONST ;сегмент констант

.DATA ; сегмент данных
    MB_OK EQU 0 ;EQU определяет константу
    STR1 DB "Моя первая программа", 0 ; строка + нулевой байт
    STR2 DB "Привет всем!", 0
    HW DD ? ; двойное слово длиной 4 байта, неинициализированно

.CODE ; сегмент кода

main PROC ;точка входа, начало main
START: ; метка

    INVOKE MessageBoxA, HW, OFFSET STR2, OFFSET STR1, MB_OK
     
    push -1                 
    CALL ExitProcess  ;вызов функции

main ENDP ; конец процедуры

end main ; конец модуля, точка входа main