[org 0x7e00]

jmp EnterProtectedMode


%include 'gdt.asm'
%include 'print.asm'

EnterProtectedMode:
    call EnableA20
    cli 
    lgdt [gdt_descriptor]
    mov eax, cr0
    or eax, 1
    mov cr0, eax
    jmp codeseg:StartProtectedMode

EnableA20:
    in al, 0x92
    or al, 2
    out 0x92, al
    ret

[bits 32]

StartProtectedMode:

    mov ax, dataseg
    mov ds, ax
    mov ss, ax
    mov es, ax
    mov fs, ax
    mov gs, ax

    mov [0xb8000], byte 'E'
    mov [0xb8002], byte 'q'
    mov [0xb8004], byte 'u'
    mov [0xb8006], byte 'i'
    mov [0xb8008], byte 't'
    mov [0xb800a], byte 'y'
    mov [0xb800c], byte 'O'
    mov [0xb800e], byte 'S'
    mov [0xb8010], byte '!'

    jmp $



times 2048-($-$$) db 0