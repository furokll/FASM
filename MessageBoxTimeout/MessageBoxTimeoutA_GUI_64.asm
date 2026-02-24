format PE64 GUI on 'NUL'
entry start
section 'furokll' readable executable

start:
    push rbp
    mov rbp, rsp
    and rsp, -0x10
    sub rsp, 0x400

    call [GetCommandLineA]

    xor rcx, rcx
    mov rdx, rax
    call @f 
    db 'MessageBoxTimeout (3 seconds)', 0
    @@:
    pop r8
    xor r9, r9
    mov qword[rsp+8*4], 0
    mov qword[rsp+8*5], 3000
    call [MessageBoxTimeoutA]

    xor rax, rax
    call [ExitProcess]

data import
    dd 0, 0, 0, RVA kernel_name, RVA kernel_table
    dd 0, 0, 0, RVA user_name, RVA user_table
    dd 0, 0, 0, 0, 0

    kernel_table:
        GetCommandLineA dq RVA _GetCommandLineA
        ExitProcess dq RVA _ExitProcess
        dq 0
    user_table:
        MessageBoxTimeoutA dq RVA _MessageBoxTimeoutA
        dq 0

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