import xml.etree.ElementTree as ET
import random
import string
import os

def adiciona_atributos_metadados(xml_content, metadados=None):
    """
    Adiciona atributos de metadados a elementos XML
    
    Args:
        xml_content: String contendo o XML ou caminho para arquivo XML
        metadados: Dicionário com pares chave-valor para adicionar como atributos
    
    Returns:
        ElementTree com os atributos adicionados
    """
    if metadados is None:
        metadados = {
            'criado_em': '2025-01-01',
            'autor': 'sistema_automatico',
            'versao': '1.0',
            'descricao': 'Arquivo com metadados adicionados automaticamente'
        }
    
    # Parse do XML
    if xml_content.strip().startswith('<'):
        # É conteúdo XML direto
        root = ET.fromstring(xml_content)
    else:
        # É caminho para arquivo
        tree = ET.parse(xml_content)
        root = tree.getroot()
    
    # Função para adicionar atributos recursivamente
    def adiciona_atributos_recursivo(element):
        # Adiciona os metadados como atributos ao elemento atual
        for chave, valor in metadados.items():
            element.set(chave, valor)
        
        # Processa os filhos recursivamente
        for child in element:
            adiciona_atributos_recursivo(child)
    
    adiciona_atributos_recursivo(root)
    
    # Retorna a árvore modificada
    if xml_content.strip().startswith('<'):
        return ET.ElementTree(root)
    else:
        return tree

def gera_nome_aleatorio(extensao='xml'):
    """Gera um nome de arquivo aleatório"""
    caracteres = string.ascii_lowercase + string.digits
    nome_aleatorio = ''.join(random.choice(caracteres) for _ in range(12))
    return f"{nome_aleatorio}.{extensao}"

def salva_xml_com_nome_aleatorio(tree, diretorio_saida='/workspace', extensao='xml'):
    """Salva o XML com um nome aleatório"""
    nome_arquivo = gera_nome_aleatorio(extensao)
    caminho_completo = os.path.join(diretorio_saida, nome_arquivo)
    
    # Adiciona declaração XML e encoding
    tree.write(caminho_completo, encoding='utf-8', xml_declaration=True)
    
    return caminho_completo

# Exemplo de uso
if __name__ == "__main__":
    # XML de exemplo
    xml_exemplo = """<?xml version="1.0" encoding="UTF-8"?>
<documentos>
    <documento id="1">
        <titulo>Documento 1</titulo>
        <conteudo>Conteúdo do documento 1</conteudo>
    </documento>
    <documento id="2">
        <titulo>Documento 2</titulo>
        <conteudo>Conteúdo do documento 2</conteudo>
    </documento>
</documentos>"""
    
    # Adiciona metadados personalizados
    metadados_personalizados = {
        'data_criacao': '2025-01-01',
        'autor': 'sistema',
        'classificacao': 'interno',
        'formato': 'padrao_v1',
        'checksum': ''.join(random.choices(string.hexdigits, k=8)).lower()
    }
    
    # Processa o XML
    tree = adiciona_atributos_metadados(xml_exemplo, metadados_personalizados)
    
    # Salva com nome aleatório
    caminho_salvo = salva_xml_com_nome_aleatorio(tree, extensao='xml')
    
    print(f"XML com atributos de metadados salvos em: {caminho_salvo}")
    
    # Mostra o conteúdo do arquivo salvo
    with open(caminho_salvo, 'r', encoding='utf-8') as f:
        print("\nConteúdo do arquivo gerado:")
        print(f.read())