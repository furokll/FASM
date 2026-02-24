format PE DLL on 'NUL'
entry DllMain
section 'furokll' readable executable

DllMain:
    mov eax, dword[esp+4*2]
    test eax, eax
    jz PROCESS_DETACH

    mov eax, 1
    ret

PROCESS_DETACH:
    xor eax, eax
    call [ExitThread]

foo_start:
    call [GetCommandLineA]

    push 3000
    push 0
    push 0
    call @f 
    db 'MessageBoxTimeout (3 seconds)', 0
    @@:
    push eax
    push 0
    call [MessageBoxTimeoutA]

data export
    dd 0                    ; Characteristics
    dd 0                    ; TimeDateStamp
    dw 0                    ; MajorVersion
    dw 0                    ; MinorVersion
    dd RVA dll_name         ; Name
    dd 1                    ; Base
    dd 2                    ; NumberOfFunctions
    dd 2                    ; NumberOfNames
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
        GetCommandLineA dd RVA _GetCommandLineA
        ExitThread dd RVA _ExitThread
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