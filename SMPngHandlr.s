    .section .data
mode_rb:    .asciz "rb"

    .section .text
    .global load_image

; load_image(const char *filename)
load_image:
    push rbp
    mov rbp, rsp
    sub rsp, 256               ; local buffer (rbp-256..rbp-1)
    mov QWORD PTR [rbp-8], rdi ; save filename

    ; try fopen(filename, "rb")
    mov rdi, QWORD PTR [rbp-8]
    lea rsi, [rip + mode_rb]
    call fopen
    test rax, rax
    jne .file_opened

    ; build path into local buffer: strcpy(dest, image_path); strcat(dest, filename)
    lea rdi, [rbp-256]
    lea rsi, [rip + image_path]
    call strcpy
    mov rsi, QWORD PTR [rbp-8]
    lea rdi, [rbp-256]
    call strcat

    ; try fopen(dest, "rb")
    lea rdi, [rbp-256]
    lea rsi, [rip + mode_rb]
    call fopen
    test rax, rax
    je .fail

.file_opened:
    mov QWORD PTR [rbp-16], rax   ; FILE*

    ; get file size
    mov rdi, rax
    xor rsi, rsi
    mov rdx, 2
    call fseek
    mov rdi, QWORD PTR [rbp-16]
    call ftell
    mov QWORD PTR [rbp-24], rax

    ; cap size to 1024
    mov rax, QWORD PTR [rbp-24]
    cmp rax, 1024
    jle .ok_size
    mov QWORD PTR [rbp-24], 1024
.ok_size:

    ; rewind and read into image_buffer
    mov rdi, QWORD PTR [rbp-16]
    xor rsi, rsi
    xor rdx, rdx
    call fseek

    lea rdi, [rip + image_buffer]
    mov rsi, 1
    mov rdx, QWORD PTR [rbp-24]
    mov rcx, QWORD PTR [rbp-16]
    call fread

    mov rdi, QWORD PTR [rbp-16]
    call fclose

    ; parse IHDR (width/height) if at least 24 bytes read
    mov rax, QWORD PTR [rbp-24]
    cmp rax, 24
    jb .done_success

    lea rsi, [rip + image_buffer]
    add rsi, 16                 ; IHDR width at offset 16
    mov eax, DWORD PTR [rsi]
    bswap eax
    mov DWORD PTR [rip + image_width], eax
    mov eax, DWORD PTR [rsi + 4]
    bswap eax
    mov DWORD PTR [rip + image_height], eax

.done_success:
    mov eax, 1
    leave
    ret

.fail:
    mov eax, 0
    leave
    ret