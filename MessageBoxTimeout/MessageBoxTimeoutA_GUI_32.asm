format PE GUI on 'NUL'
entry start
section 'furokll' readable executable

start:
    call [GetCommandLineA]

    push 3000
    push 0
    push 0
    call @f 
    db '', 0
    @@:
    push eax
    push 0
    call [MessageBoxTimeoutA]

    xor eax, eax
    call [ExitProcess]

data import
    dd 0, 0, 0, RVA kernel_name, RVA kernel_table
    dd 0, 0, 0, RVA user_name, RVA user_table
    dd 0, 0, 0, 0, 0

    kernel_table:
        GetCommandLineA dd RVA _GetCommandLineA
        ExitProcess dd RVA _ExitProcess
        dd 0
    user_table:
        MessageBoxTimeoutA dd RVA _MessageBoxTimeoutA
        dd 0

    kernel_name   db 'kernel32.dll',0
    user_name   db 'user32.dll',0

; kernel32.dll
    _GetCommandLineA:
        dw 0
        db 'GetCommandLineA',0
    _ExitProcess:
        dw 0
        db 'ExitProcess',0
; user32.dll
    _MessageBoxTimeoutA:
        dw 0
        db 'MessageBoxTimeoutA',0
end data