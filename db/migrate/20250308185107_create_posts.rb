class CreatePosts < ActiveRecord::Migration[7.2]
  def change
    create_table :posts do |t|
      # Chave estrangeira para associar o post ao usuário que o criou
      t.belongs_to :user, null: false, foreign_key: true

      # Conteudo do post (obrigatório)
      t.text :content, null: false

      # Título do post (obrigatório)
      t.string :title, null: false

      # Descrição do post (obrigatória)
      t.text :description, null: false

      # Colunas created_at e updated_at
      t.timestamps
    end
  end
end
