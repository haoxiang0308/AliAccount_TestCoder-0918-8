# Acesso à Memória em Assembly x86

Este programa demonstra como acessar memória em assembly x86 para armazenar dados e salvá-los em um arquivo com nome aleatório.

## Funcionalidades

1. **Acesso à memória**: O programa aloca buffers na seção `.bss` e copia dados da seção `.data` para esses buffers usando instruções como `movsb` e `rep movsb`.

2. **Geração de nome aleatório**: O programa lê bytes aleatórios do dispositivo `/dev/urandom` e os utiliza para gerar um sufixo aleatório para o nome do arquivo.

3. **Operações de E/S**: O programa cria um arquivo com o nome gerado aleatoriamente e escreve os dados armazenados na memória nesse arquivo.

## Estrutura do Código

- **Seção .data**: Contém strings e constantes estáticas
- **Seção .bss**: Área de dados não inicializados, usada para buffers
- **Seção .text**: Código executável que implementa as funcionalidades

## Como Executar

```bash
# Compilar
nasm -f elf32 memory_access.asm -o memory_access.o
ld -m elf_i386 memory_access.o -o memory_access

# Executar
./memory_access
```

Após a execução, um arquivo com nome começando com "random_file_" e sufixo aleatório será criado contendo os dados armazenados em memória.