# Exemplo de receita Chef usando template
require 'securerandom'

# Definindo variáveis para o template
template_variables = {
  server_name: 'myapp-server',
  port: 8080,
  database_host: 'localhost',
  debug_mode: true,
  ssl_enabled: true,
  ssl_cert_path: '/etc/ssl/certs/myapp.crt',
  ssl_key_path: '/etc/ssl/private/myapp.key',
  allowed_users: ['admin', 'user1', 'user2']
}

# Gerando um nome aleatório para o arquivo de configuração
random_filename = "config_#{SecureRandom.hex(8)}.conf"

# Usando o resource template do Chef
template "/tmp/#{random_filename}" do
  source 'config_template.erb'  # Este é o template que criamos
  variables template_variables
  owner 'root'
  group 'root'
  mode '0644'
  action :create
end

puts "Arquivo de configuração gerado com nome aleatório: #{random_filename}"