class CreateComments < ActiveRecord::Migration[7.0] # Atualize a versão se necessário
  def change
    create_table :comments do |t|  # Criação da tabela 'comments'
      t.text :content  # Campo para o conteúdo do comentário
      t.references :user, null: false, foreign_key: true  # Relacionamento com o usuário (não pode ser nulo e com chave estrangeira)
      t.references :post, null: false, foreign_key: true  # Relacionamento com o post (não pode ser nulo e com chave estrangeira)

      t.timestamps  # Adiciona campos de data e hora para created_at e updated_at
    end

    # Adicionando índices para melhorar a performance ao buscar comentários específicos
    add_index :comments, [ :user_id, :post_id ]  # Índice composto para buscar comentários de um usuário em um post
  end
end
