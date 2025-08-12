source "https://rubygems.org"

# Core do projeto: Framework e ferramentas principais
gem "rails", "7.2.2.1" # Versão estável do Rails
gem "propshaft"       # Gerenciamento do pipeline de assets
gem "pg"              # Banco de dados PostgreSQL para todos os ambientes
gem "puma", ">= 5.0"  # Servidor web para executar a aplicação
gem "importmap-rails" # Para gestão de JavaScript via import maps

# Front-end e design
gem "bootstrap", "~> 5.3"  # Framework de front-end para estilização e responsividade
gem "sassc-rails"          # Suporte para Sass (pré-processador de CSS)

# Autenticação
gem "devise"                     # Gem para autenticação de usuários
gem "bcrypt", "~> 3.1.7"         # Criptografia de senhas para Devise


# Desempenho e otimização
gem "bootsnap", require: false # Acelera o boot do Rails


# Sprockets
gem "sprockets-rails"

# Webpacker
gem "webpacker"




# Variáveis de Ambiente
gem "dotenv-rails", groups: [ :development, :test ] # Carregar variáveis de ambiente

# Desenvolvimento e testes
group :development, :test do
  gem "rspec-rails", "~> 8.0"            # Framework de testes
  gem "factory_bot_rails"               # Gerador de dados para testes
  gem "capybara"                        # Testes de integração e sistema
  gem "selenium-webdriver"              # Driver para testes de sistema
  gem "debug", platforms: %i[mri windows], require: "debug/prelude" # Debugger avançado
  gem "rubocop-rails-omakase", require: false # Estilo de código para Rails
  gem "redis", "~> 5.0"
  gem "sidekiq"
end

# Desenvolvimento
group :development do
  gem "web-console"   # Console interativo em páginas de erro
end

# Testes
group :test do
  gem "brakeman", require: false # Análise de segurança da aplicação
end
