%include "window.asm"

section .text
  global main

  print:
    mov rax, 1 ; write
    mov rdi, 1 ; stdout
    syscall
    ret

  main:
    sub rsp, 8

    mov rdx, start_len
    mov rsi, start_msg
    call print

    call window_create_handle
    mov [window], rax
    
    mov rdi, [window]
    mov rsi, 700 ; window width
    mov rdx, 300 ; window height
    mov rcx, title ; window title
    call window_create
    cmp rax, 0
    jne .exit

    mov rdi, [window]
    call window_make_opengl_context
    cmp rax, 0
    jne .exit
    
  .loop:
    mov rdi, [window]
    call window_is_open
    cmp rax, 0
    je .done

    mov rdi, [window]
    call window_poll_events
    cmp rax, 0
    jne .exit

    mov rdi, [window]
    call window_swap_buffers
    cmp rax, 0
    jne .exit

    jmp .loop

  .done:
    mov rdx, stop_len
    mov rsi, stop_msg
    call print

    mov rdi, [window]
    call window_destroy
    mov rax, 0

  .exit:
    add rsp, 8
    ret

section .bss
  window resq 1

section .data
  start_msg db "Starting window-asm...", 0xA
  start_len equ $ - start_msg
  stop_msg db "Stopping window-asm...", 0xA
  stop_len equ $ - stop_msg
  title db "Window title...", 0x0
