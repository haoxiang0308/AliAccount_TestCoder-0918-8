import json
import random
import string
import os


def save_user_data(user_data, base_filename="user_data"):
    """
    Manipula um dicionário para armazenar dados de usuário e salva em um arquivo com nome aleatório.
    
    Args:
        user_data (dict): Dicionário contendo os dados do usuário
        base_filename (str): Nome base para o arquivo (padrão: "user_data")
    
    Returns:
        str: Caminho do arquivo onde os dados foram salvos
    """
    # Verifica se o input é um dicionário
    if not isinstance(user_data, dict):
        raise ValueError("user_data deve ser um dicionário")
    
    # Gera um nome de arquivo aleatório
    random_suffix = ''.join(random.choices(string.ascii_letters + string.digits, k=8))
    filename = f"{base_filename}_{random_suffix}.json"
    
    # Salva os dados em formato JSON
    with open(filename, 'w', encoding='utf-8') as file:
        json.dump(user_data, file, ensure_ascii=False, indent=4)
    
    print(f"Dados do usuário salvos em: {filename}")
    return filename


def load_user_data(filename):
    """
    Carrega dados de usuário de um arquivo JSON.
    
    Args:
        filename (str): Nome do arquivo a ser carregado
    
    Returns:
        dict: Dicionário contendo os dados do usuário
    """
    if not os.path.exists(filename):
        raise FileNotFoundError(f"O arquivo {filename} não existe")
    
    with open(filename, 'r', encoding='utf-8') as file:
        user_data = json.load(file)
    
    return user_data


def update_user_data(filename, new_data):
    """
    Atualiza dados de usuário em um arquivo existente.
    
    Args:
        filename (str): Nome do arquivo a ser atualizado
        new_data (dict): Novos dados a serem adicionados/atualizados
    
    Returns:
        str: Caminho do arquivo atualizado
    """
    if os.path.exists(filename):
        # Carrega dados existentes
        existing_data = load_user_data(filename)
        # Atualiza com novos dados
        existing_data.update(new_data)
        user_data = existing_data
    else:
        user_data = new_data
    
    # Salva os dados atualizados
    with open(filename, 'w', encoding='utf-8') as file:
        json.dump(user_data, file, ensure_ascii=False, indent=4)
    
    print(f"Dados do usuário atualizados em: {filename}")
    return filename


# Exemplo de uso
if __name__ == "__main__":
    # Exemplo de dados de usuário
    user_info = {
        "nome": "João Silva",
        "idade": 30,
        "email": "joao.silva@example.com",
        "cidade": "São Paulo",
        "profissao": "Engenheiro"
    }
    
    # Salva os dados em um arquivo com nome aleatório
    saved_file = save_user_data(user_info)
    
    # Carrega os dados do arquivo
    loaded_data = load_user_data(saved_file)
    print("\nDados carregados do arquivo:")
    print(json.dumps(loaded_data, indent=2, ensure_ascii=False))
    
    # Atualiza os dados
    updated_info = {
        "idade": 31,
        "telefone": "+55 11 99999-9999"
    }
    
    update_user_data(saved_file, updated_info)
    
    # Carrega e exibe os dados atualizados
    updated_data = load_user_data(saved_file)
    print("\nDados após atualização:")
    print(json.dumps(updated_data, indent=2, ensure_ascii=False))