format PE64 DLL on 'NUL'
entry DllMain
section 'furokll' readable executable

DllMain:
    test rax, rax
    jz PROCESS_DETACH

    mov rax, 1
    ret

PROCESS_DETACH:
    xor rax, rax
    call [ExitThread]

foo_start:
    push rbp
    mov rbp, rsp
    and rsp, -0x10
    sub rsp, 0x400
; ----------------------------------------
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

    mov rax, 1
; ----------------------------------------
    mov rsp, rbp
    pop rbp
    ret

data export
    dd 0                    ; Characteristics
    dd 0                    ; TimeDateStamp
    dw 0                    ; MajorVersion
    dw 0                    ; MinorVersion
    dd RVA dll_name         ; Name
    dd 1                    ; Base
    dd 1                    ; NumberOfFunctions
    dd 1                    ; NumberOfNames
    dd RVA addresses_table  ; AddressOfFunctions
    dd RVA names_table      ; AddressOfNames
    dd RVA ordinals_table   ; AddressOfNameOrdinals

    names_table:
        dd RVA foo_start_name
    addresses_table:
        dd RVA foo_start
    ordinals_table:
        dw 0

    foo_start_name db 'start', 0
    dll_name    db '', 0
end data

data import
    dd 0, 0, 0, RVA kernel_name, RVA kernel_table
    dd 0, 0, 0, RVA user_name, RVA user_table
    dd 0, 0, 0, 0, 0

    kernel_table:
        GetCommandLineA dq RVA _GetCommandLineA
        ExitThread dq RVA _ExitThread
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
    _ExitThread:
        dw 0
        db 'ExitThread',0
; user32.dll
    _MessageBoxTimeoutA:
        dw 0
        db 'MessageBoxTimeoutA',0
end data

data fixups
end data