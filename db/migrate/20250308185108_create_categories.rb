class CreateCategories < ActiveRecord::Migration[7.2]
  def change
    create_table :categories do |t|
      t.string :name, null: false     # Nome da categoria, único e obrigatório


      t.timestamps
    end

    # Criação do índice único para o nome
    add_index :categories, :name, unique: true
  end
end
