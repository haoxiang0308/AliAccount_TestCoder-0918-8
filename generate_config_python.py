import random
import string
from datetime import datetime

# Lendo o template
with open('/workspace/config_template.erb', 'r') as f:
    template_content = f.read()

# Definindo variáveis para o template
template_variables = {
    'server_name': 'myapp-server',
    'port': 8080,
    'database_host': 'localhost',
    'debug_mode': True,
    'ssl_enabled': True,
    'ssl_cert_path': '/etc/ssl/certs/myapp.crt',
    'ssl_key_path': '/etc/ssl/private/myapp.key',
    'allowed_users': ['admin', 'user1', 'user2']
}

# Função para processar o template (substituição simples de variáveis)
def process_template(template, variables):
    # Primeiro, substituir variáveis simples <%= @variavel %>
    result = template
    for key, value in variables.items():
        if isinstance(value, bool):
            str_value = str(value).lower()
        elif isinstance(value, list):
            # Para listas, não faremos substituição direta aqui, mas processaremos separadamente
            continue
        else:
            str_value = str(value)
        result = result.replace(f'<%= @{key} %>', str_value)
    
    # Processar blocos condicionais <% if @ssl_enabled %>
    if variables.get('ssl_enabled'):
        # Extrair conteúdo entre if e else
        start_marker = '<% if @ssl_enabled %>'
        else_marker = '<% else %>'
        end_marker = '<% end %>'
        
        start_idx = result.find(start_marker)
        if start_idx != -1:
            else_idx = result.find(else_marker)
            end_idx = result.find(end_marker)
            
            if else_idx != -1 and end_idx != -1 and else_idx > start_idx and end_idx > else_idx:
                # Pegar conteúdo entre if e else, remover o else e o conteúdo após else até end
                content_if = result[start_idx + len(start_marker):else_idx]
                content_else = result[else_idx + len(else_marker):end_idx]
                
                # Substituir todo o bloco if-else-end pelo conteúdo do if
                result = result[:start_idx] + content_if + result[end_idx + len(end_marker):]
            elif end_idx != -1 and end_idx > start_idx:
                # Apenas conteúdo if-end, sem else
                content_if = result[start_idx + len(start_marker):end_idx]
                result = result[:start_idx] + content_if + result[end_idx + len(end_marker):]
    else:
        # Remover conteúdo entre if e else, e entre else e end
        start_marker = '<% if @ssl_enabled %>'
        else_marker = '<% else %>'
        end_marker = '<% end %>'
        
        start_idx = result.find(start_marker)
        if start_idx != -1:
            else_idx = result.find(else_marker)
            end_idx = result.find(end_marker)
            
            if else_idx != -1 and end_idx != -1 and else_idx > start_idx and end_idx > else_idx:
                # Pegar conteúdo entre else e end, remover o if e o conteúdo antes do else
                content_else = result[else_idx + len(else_marker):end_idx]
                result = result[:start_idx] + content_else + result[end_idx + len(end_marker):]
            elif end_idx != -1 and end_idx > start_idx:
                # Apenas conteúdo if-end, remover tudo
                result = result[:start_idx] + result[end_idx + len(end_marker):]
    
    # Processar loops <% @allowed_users.each do |user| %>
    start_loop = '<% @allowed_users.each do |user| %>'
    end_loop = '<% end %>'
    
    start_idx = result.find(start_loop)
    end_idx = result.find(end_loop)
    
    if start_idx != -1 and end_idx != -1:
        loop_content = result[start_idx + len(start_loop):end_idx]
        # Remover espaços em branco extras
        loop_content = loop_content.strip()
        
        # Criar o conteúdo repetido para cada usuário
        user_blocks = []
        for user in variables['allowed_users']:
            processed_line = loop_content.replace('<%= user %>', user)
            user_blocks.append(processed_line)
        
        user_block = '\n'.join(user_blocks)
        
        # Substituir o loop inteiro pelo conteúdo repetido
        result = result[:start_idx] + user_block + result[end_idx + len(end_loop):]
    
    return result

# Gerando um nome aleatório para o arquivo de configuração
random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
random_filename = f"config_{random_string}.conf"

# Processando o template com as variáveis
rendered_content = process_template(template_content, template_variables)

# Escrevendo o arquivo de configuração gerado
with open(f'/workspace/{random_filename}', 'w') as f:
    f.write(rendered_content)

print("Template Chef criado com sucesso!")
print(f"Arquivo de configuração gerado com nome aleatório: {random_filename}")
print("Conteúdo do arquivo:")
print("="*50)
print(rendered_content)