# Template Chef para Geração de Arquivos de Configuração

Este projeto demonstra como usar um template no estilo Chef para gerar arquivos de configuração com nome aleatório.

## Arquivos criados

1. `config_template.erb` - Template ERB (Embedded Ruby) no estilo Chef
2. `generate_config_python.py` - Script Python que simula o processamento de template do Chef
3. `config_*.conf` - Arquivos de configuração gerados com nomes aleatórios

## Estrutura do Template

O template `config_template.erb` contém:

- Variáveis simples (ex: `<%= @server_name %>`)
- Blocos condicionais (ex: `<% if @ssl_enabled %> ... <% end %>`)
- Loops (ex: `<% @allowed_users.each do |user| %> ... <% end %>`)

## Funcionamento

O script Python lê o template ERB, substitui as variáveis, processa condicionais e loops, e gera um arquivo de configuração com um nome aleatório no formato `config_xxxxxxxx.conf`.

## Resultado

O resultado é um arquivo de configuração com valores específicos baseados nas variáveis definidas no script, com um nome de arquivo gerado aleatoriamente.