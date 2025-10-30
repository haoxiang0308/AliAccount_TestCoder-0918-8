# Programa Haskell - Gravador de Arquivo com Nome Aleatório

## Descrição
Este programa Haskell lê entrada do usuário e salva em um arquivo com nome aleatório.

## Funcionalidades
- Lê múltiplas linhas de entrada do usuário
- Gera nomes de arquivo aleatórios combinando timestamp e número aleatório
- Salva o conteúdo em um arquivo .txt

## Como o programa funciona

### Função `generateRandomFileName`
- Gera um número aleatório entre 100000 e 999999
- Obtém o timestamp atual no formato YYYYMMDD_HHMMSS
- Combina esses valores para criar um nome de arquivo único como `file_YYYYMMDD_HHMMSS_123456.txt`

### Função `readUserInput`
- Lê linhas de entrada do usuário até que uma linha vazia seja inserida
- Retorna o texto completo como uma única string

### Função `main`
- Exibe mensagem de boas-vindas
- Lê a entrada do usuário
- Gera um nome de arquivo aleatório
- Escreve o conteúdo no arquivo
- Informa ao usuário o nome do arquivo criado

## Para executar o programa
Se o GHC (Glasgow Haskell Compiler) estiver instalado, execute:

```bash
ghc random_file_writer.hs
./random_file_writer
```

Ou, para interpretar diretamente:

```bash
runhaskell random_file_writer.hs
```

## Dependências
- `System.Random`: para geração de números aleatórios
- `Data.Time`: para obter o timestamp
- `Control.Monad`: para operações monádicas
- `Data.Char`: para funções de caracteres (não estritamente necessário neste caso)

## Exemplo de uso
1. Execute o programa
2. Digite seu texto linha por linha
3. Pressione Enter em uma linha vazia para finalizar
4. O programa criará um arquivo com nome aleatório contendo seu texto