#!/usr/bin/env python3
"""
Script de teste para demonstrar a funcionalidade equivalente à função PowerShell
que obtém informações do sistema e salva em um arquivo com nome aleatório.
"""

import platform
import os
import psutil  # Se disponível
import datetime
import random
import subprocess

def get_system_info():
    """Obtém informações do sistema e salva em um arquivo com nome aleatório."""
    try:
        # Coleta informações do sistema
        system_info = {
            "ComputerName": platform.node(),
            "UserName": os.environ.get('USER', os.environ.get('USERNAME', 'Unknown')),
            "OS": platform.system(),
            "OSVersion": platform.version(),
            "Architecture": platform.architecture()[0],
            "TotalPhysicalMemory": f"{psutil.virtual_memory().total / (1024**3):.2f} GB" if 'psutil' in globals() else "N/A",
            "FreePhysicalMemory": f"{psutil.virtual_memory().available / (1024**3):.2f} GB" if 'psutil' in globals() else "N/A",
            "Processor": platform.processor() or "Unknown",
            "LocalTime": datetime.datetime.now().strftime("%Y-%m-%d %H:%M:%S")
        }
    except:
        # Fallback se psutil não estiver disponível
        system_info = {
            "ComputerName": platform.node(),
            "UserName": os.environ.get('USER', os.environ.get('USERNAME', 'Unknown')),
            "OS": platform.system(),
            "OSVersion": platform.version(),
            "Architecture": platform.architecture()[0],
            "TotalPhysicalMemory": "N/A",
            "FreePhysicalMemory": "N/A",
            "Processor": platform.processor() or "Unknown",
            "LocalTime": datetime.datetime.now().strftime("%Y-%m-%d %H:%M:%S")
        }

    # Formata as informações
    info_string = "Informações do Sistema\n"
    info_string += "=" * 30 + "\n"
    for key, value in system_info.items():
        info_string += f"{key} : {value}\n"

    # Gera um nome de arquivo aleatório
    timestamp = datetime.datetime.now().strftime("%Y%m%d_%H%M%S")
    random_num = random.randint(1000, 9999)
    random_filename = f"SystemInfo_{timestamp}_{random_num}.txt"

    # Salva as informações no arquivo
    with open(random_filename, 'w', encoding='utf-8') as f:
        f.write(info_string)

    print(f"Informações do sistema salvas em: {random_filename}")
    return random_filename

if __name__ == "__main__":
    get_system_info()