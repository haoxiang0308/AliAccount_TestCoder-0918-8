require 'securerandom'

# Lendo o template
template_content = File.read('/workspace/config_template.erb')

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

# Criando um contexto para avaliação do template
class TemplateContext
  def initialize(variables)
    variables.each { |key, value| instance_variable_set("@#{key}", value) }
  end
  
  def get_binding
    binding
  end
end

# Gerando um nome aleatório para o arquivo de configuração
random_filename = "config_#{SecureRandom.hex(8)}.conf"

# Avaliando o template com as variáveis
context = TemplateContext.new(template_variables)
rendered_content = eval('"#{template_content}"', context.get_binding)

# Escrevendo o arquivo de configuração gerado
File.write("/workspace/#{random_filename}", rendered_content)

puts "Template Chef criado com sucesso!"
puts "Arquivo de configuração gerado com nome aleatório: #{random_filename}"
puts "Conteúdo do arquivo:"
puts "="*50
puts rendered_content