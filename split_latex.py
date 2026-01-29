#!/usr/bin/env python3
"""
Script para dividir um documento LaTeX em seções e subseções.
Salva o resultado em um arquivo com nome aleatório.
"""

import re
import random
import string


def generate_random_filename(extension='.tex', length=10):
    """Gera um nome de arquivo aleatório."""
    letters = string.ascii_lowercase
    random_part = ''.join(random.choice(letters) for _ in range(length))
    return f"output_{random_part}{extension}"


def parse_latex_sections(content):
    """
    Parseia o conteúdo LaTeX e extrai seções e subseções.
    Retorna uma lista de tuplos (tipo, título, conteúdo).
    """
    # Padrões para seções no LaTeX
    section_patterns = {
        'part': (r'\\part\{(.*?)\}\s*(.*?)(?=\\[a-zA-Z]*\{|\Z)', r'\\part\{(.*?)\}'),
        'chapter': (r'\\chapter\{(.*?)\}\s*(.*?)(?=\\[a-zA-Z]*\{|\Z)', r'\\chapter\{(.*?)\}'),
        'section': (r'\\section\{(.*?)\}\s*(.*?)(?=\\[a-zA-Z]*\{|\Z)', r'\\section\{(.*?)\}'),
        'subsection': (r'\\subsection\{(.*?)\}\s*(.*?)(?=\\[a-zA-Z]*\{|\Z)', r'\\subsection\{(.*?)\}'),
        'subsubsection': (r'\\subsubsection\{(.*?)\}\s*(.*?)(?=\\[a-zA-Z]*\{|\Z)', r'\\subsubsection\{(.*?)\}'),
    }
    
    sections = []
    
    # Encontra todos os comandos de seção com seus conteúdos
    for sec_type, (full_pattern, title_pattern) in section_patterns.items():
        matches = re.finditer(full_pattern, content, re.DOTALL)
        for match in matches:
            title = match.group(1)
            body = match.group(2).strip() if match.group(2) else ""
            sections.append((sec_type, title, body))
    
    # Se não encontrou seções, retorna o conteúdo completo como uma "section" principal
    if not sections:
        sections.append(('document', 'Conteúdo', content.strip()))
    
    return sections


def create_latex_document(sections):
    """
    Cria um documento LaTeX formatado a partir das seções.
    """
    output = []
    output.append("% Documento LaTeX dividido em seções")
    output.append("% Gerado automaticamente por script")
    output.append("")
    
    current_level = 0
    
    for sec_type, title, body in sections:
        # Adiciona o comando de seção
        if sec_type == 'part':
            output.append(f"\\part{{{title}}}")
        elif sec_type == 'chapter':
            output.append(f"\\chapter{{{title}}}")
        elif sec_type == 'section':
            output.append(f"\\section{{{title}}}")
        elif sec_type == 'subsection':
            output.append(f"\\subsection{{{title}}}")
        elif sec_type == 'subsubsection':
            output.append(f"\\subsubsection{{{title}}}")
        elif sec_type == 'document':
            output.append("% Conteúdo principal do documento")
        
        # Adiciona o corpo se houver
        if body:
            output.append("")
            output.append(body)
        
        output.append("")
    
    return "\n".join(output)


def split_latex_file(input_file=None, content=None):
    """
    Divide um documento LaTeX em seções e subseções.
    
    Args:
        input_file: Caminho para o arquivo LaTeX de entrada (opcional)
        content: Conteúdo LaTeX como string (opcional)
    
    Returns:
        Tuple: (nome do arquivo gerado, conteúdo do arquivo)
    """
    # Obtém o conteúdo LaTeX
    if content is None and input_file is not None:
        with open(input_file, 'r', encoding='utf-8') as f:
            content = f.read()
    elif content is None:
        raise ValueError("Você deve fornecer um arquivo ou conteúdo LaTeX.")
    
    # Parseia as seções
    sections = parse_latex_sections(content)
    
    # Cria o novo documento
    new_content = create_latex_document(sections)
    
    # Gera o nome do arquivo aleatório
    output_filename = generate_random_filename()
    output_path = f"/workspace/{output_filename}"
    
    # Salva o arquivo
    with open(output_path, 'w', encoding='utf-8') as f:
        f.write(new_content)
    
    return output_filename, new_content


if __name__ == "__main__":
    import sys
    
    if len(sys.argv) > 1:
        # Usado como script standalone com arquivo como argumento
        input_file = sys.argv[1]
        output_file, content = split_latex_file(input_file=input_file)
        print(f"Documento processado. Arquivo de saída: {output_file}")
    else:
        # Exemplo de uso com conteúdo inline
        sample_latex = r"""
\documentclass{article}
\begin{document}

\title{Exemplo de Documento LaTeX}
\author{Autor Exemplo}
\date{\today}

\maketitle

\section{Introdução}
Este é um exemplo de documento LaTeX dividido em seções.
Aqui está alguma introdução sobre o tema.

\section{Fundamentação Teórica}
Esta seção apresenta os conceitos teóricos fundamentais.

\subsection{Conceitos Básicos}
Os conceitos básicos são importantes para entender o tema.

\subsection{Teorias Principais}
Existem várias teorias importantes neste campo de estudo.

\section{Metodologia}
A metodologia empregada neste trabalho foi a seguinte.

\section{Resultados}
Os resultados obtidos são apresentados a seguir.

\subsection{Análise Quantitativa}
A análise quantitativa mostra os seguintes dados.

\subsection{Análise Qualitativa}
A análise qualitativa complementa os resultados.

\section{Conclusão}
As conclusões do trabalho são apresentadas nesta seção final.

\end{document}
"""
        
        output_file, output_content = split_latex_file(content=sample_latex)
        print(f"Documento processado. Arquivo de saída: {output_file}")
        print("\nConteúdo gerado:")
        print(output_content)
