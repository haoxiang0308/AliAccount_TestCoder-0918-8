section .data
    ; Dados estáticos
    msg db 'Dados armazenados na memoria', 10
    msg_len equ $ - msg
    filename_prefix db 'random_file_', 0
    random_chars db 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789', 0
    filename db 'random_file_', 0, 0, 0, 0, 0, 0  ; Espaço para nome aleatório (até 6 caracteres aleatórios)
    newline db 10

section .bss
    ; Área de dados não inicializados
    buffer resb 256    ; Buffer para armazenar dados temporários
    file_descriptor resb 4
    random_bytes resb 6 ; Buffer para bytes aleatórios

section .text
    global _start

_start:
    ; Copiar mensagem para o buffer (acessando memória)
    mov esi, msg        ; Fonte: mensagem
    mov edi, buffer     ; Destino: buffer na memória
    mov ecx, msg_len    ; Contador: tamanho da mensagem
    cld                 ; Limpar flag de direção
    rep movsb           ; Copiar string para o buffer

    ; Adicionar caractere nulo ao final
    mov byte [buffer + msg_len], 0

    ; Ler bytes aleatórios do dispositivo /dev/urandom
    mov eax, 5          ; sys_open
    mov ebx, random_source
    mov ecx, 0          ; O_RDONLY
    int 0x80
    mov ebx, eax        ; fd para /dev/urandom

    mov eax, 3          ; sys_read
    mov ecx, random_bytes ; buffer para armazenar bytes aleatórios
    mov edx, 6          ; ler 6 bytes
    int 0x80

    mov eax, 6          ; sys_close
    int 0x80            ; fechar /dev/urandom

    ; Gerar nome de arquivo aleatório usando os bytes lidos
    mov esi, random_bytes   ; Fonte: bytes aleatórios
    mov edi, filename + 12  ; Destino: parte do nome após 'random_file_'
    mov ecx, 6              ; Contador: 6 caracteres
    .loop_random:
        lodsb               ; Carregar byte aleatório em AL
        cmp al, 0
        je .skip_zero        ; Pular se for zero
        xor edx, edx        ; Limpar edx
        mov dl, al
        mov bl, 62          ; Tamanho da string de caracteres possíveis
        div bl              ; Dividir por 62
        mov al, dl          ; Resto da divisão
        mov ebx, random_chars
        xlat                ; Substituir por caractere válido
        stosb               ; Armazenar caractere no nome do arquivo
        loop .loop_random
        jmp .done_random
    .skip_zero:
        mov al, 'A'         ; Usar 'A' como fallback
        stosb
        loop .loop_random
    .done_random:

    ; Abrir arquivo para escrita (com nome aleatório real)
    mov eax, 5          ; sys_open
    mov ebx, filename   ; nome do arquivo com sufixo aleatório
    mov ecx, 577        ; flags: O_CREAT|O_WRONLY|O_TRUNC
    mov edx, 0644q      ; permissões
    int 0x80            ; chamar kernel
    mov [file_descriptor], eax

    ; Escrever dados do buffer no arquivo
    mov eax, 4          ; sys_write
    mov ebx, [file_descriptor]  ; descritor do arquivo
    mov ecx, buffer     ; dados a escrever
    mov edx, msg_len    ; quantidade de bytes
    int 0x80            ; chamar kernel

    ; Fechar arquivo
    mov eax, 6          ; sys_close
    mov ebx, [file_descriptor]
    int 0x80            ; chamar kernel

    ; Encerrar programa
    mov eax, 1          ; sys_exit
    xor ebx, ebx        ; código de saída 0
    int 0x80            ; chamar kernel

section .data
    random_source db '/dev/urandom', 0