import xml.etree.ElementTree as ET
import random
import string
import sys
import os
from datetime import datetime

def adiciona_metadados_xml(xml_content):
    """
    Adiciona atributos de metadados a elementos XML
    """
    # Parse do XML
    root = ET.fromstring(xml_content)
    
    # Adiciona atributos de metadados a todos os elementos
    for elem in root.iter():
        # Adiciona um ID único
        elem.set('id', ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)))
        # Adiciona timestamp
        elem.set('timestamp', datetime.now().isoformat())
        # Adiciona versão
        elem.set('version', '1.0')
        
    return root

def gera_nome_aleatorio():
    """
    Gera um nome de arquivo aleatório
    """
    prefixo = 'xml_metadados_'
    sufixo = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.xml'
    return prefixo + sufixo

def processa_arquivo_xml(caminho_entrada):
    """
    Processa um arquivo XML existente, adicionando metadados e salvando com nome aleatório
    """
    # Lê o conteúdo do arquivo XML
    with open(caminho_entrada, 'r', encoding='utf-8') as f:
        xml_content = f.read()
    
    # Adiciona metadados ao XML
    root_com_metadados = adiciona_metadados_xml(xml_content)
    
    # Gera nome de arquivo aleatório
    nome_arquivo = gera_nome_aleatorio()
    
    # Salva o XML com metadados em arquivo
    ET.ElementTree(root_com_metadados).write(nome_arquivo, encoding='utf-8', xml_declaration=True)
    
    print(f"XML com metadados salvo em: {nome_arquivo}")
    return nome_arquivo

def main():
    if len(sys.argv) > 1:
        # Se um caminho de arquivo foi fornecido como argumento
        caminho_entrada = sys.argv[1]
        if not os.path.exists(caminho_entrada):
            print(f"Erro: Arquivo {caminho_entrada} não encontrado.")
            return
        
        print(f"Processando arquivo: {caminho_entrada}")
        nome_arquivo_saida = processa_arquivo_xml(caminho_entrada)
        print(f"Processamento concluído. Arquivo de saída: {nome_arquivo_saida}")
    else:
        # Exemplo de uso com XML interno
        xml_exemplo = """<?xml version="1.0" encoding="UTF-8"?>
<document>
    <header>
        <title>Exemplo de Documento</title>
        <author>João Silva</author>
    </header>
    <body>
        <section id="intro">
            <paragraph>Este é um exemplo de conteúdo XML.</paragraph>
        </section>
        <section id="content">
            <paragraph>Este documento terá atributos de metadados adicionados.</paragraph>
        </section>
    </body>
</document>"""
        
        print("Processando XML de exemplo...")
        
        # Adiciona metadados ao XML
        root_com_metadados = adiciona_metadados_xml(xml_exemplo)
        
        # Gera nome de arquivo aleatório
        nome_arquivo = gera_nome_aleatorio()
        
        # Salva o XML com metadados em arquivo
        ET.ElementTree(root_com_metadados).write(nome_arquivo, encoding='utf-8', xml_declaration=True)
        
        print(f"XML com metadados salvo em: {nome_arquivo}")
        
        # Exibe o XML resultante
        print("\nConteúdo do XML com metadados:")
        print(ET.tostring(root_com_metadados, encoding='unicode'))

if __name__ == "__main__":
    main()