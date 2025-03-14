class DeviseCreateUsers < ActiveRecord::Migration[7.2]
  def change
    # Criação da tabela 'users' com colunas e configurações do Devise
    create_table :users do |t|
      ## Database authenticatable
      t.string :email,                  null: false, default: ""  # Coluna para armazenar o e-mail do usuário, não pode ser nulo
      t.string :encrypted_password,     null: false, default: ""  # Coluna para armazenar a senha criptografada, não pode ser nula
      t.string :name,                   null: false, default: ""  # Coluna para armazenar o nome do usuário, não pode ser nula
      t.string :username,               null: false, default: ""  # Coluna para armazenar o nome de usuário, não pode ser nulo

      ## Recoverable
      t.string   :reset_password_token  # Token para redefinição de senha, gerado automaticamente
      t.datetime :reset_password_sent_at  # Data e hora em que o token de redefinição de senha foi enviado

      ## Rememberable
      t.datetime :remember_created_at  # Data e hora em que o "lembre-se de mim" foi ativado

      ## Trackable
      # Comentado, mas pode ser ativado se desejar rastrear o número de logins e o IP do usuário
      # t.integer  :sign_in_count, default: 0, null: false
      # t.datetime :current_sign_in_at
      # t.datetime :last_sign_in_at
      # t.string   :current_sign_in_ip
      # t.string   :last_sign_in_ip

      ## Confirmable (para e-mails confirmados, caso seja ativado)
      # t.string   :confirmation_token
      # t.datetime :confirmed_at
      # t.datetime :confirmation_sent_at
      # t.string   :unconfirmed_email # Apenas se estiver usando reconfirmable

      ## Lockable (para bloqueio após várias tentativas de login com falha)
      # t.integer  :failed_attempts, default: 0, null: false
      # t.string   :unlock_token
      # t.datetime :locked_at

      t.timestamps null: false  # Cria as colunas de data e hora de criação e atualização do usuário
    end

    # Índices para otimizar consultas e garantir unicidade dos campos
    add_index :users, :email, unique: true  # Cria um índice único para o campo 'email', para evitar duplicatas
    add_index :users, :reset_password_token, unique: true  # Cria um índice único para o token de redefinição de senha
    add_index :users, :username, unique: true  # Cria um índice único para o campo 'username', garantindo que não haja usuários com o mesmo nome de usuário
  end
end
