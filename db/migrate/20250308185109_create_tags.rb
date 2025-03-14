class CreateTags < ActiveRecord::Migration[7.2]
  def change
    create_table :tags do |t|
      t.string :name, null: false    # Nome da tag, único e obrigatório

      t.timestamps
    end

    # Criação do índice único para o nome
    add_index :tags, :name, unique: true
  end
end
