class CreateCategoriesPostsJoinTable < ActiveRecord::Migration[7.2]
  def change
    create_table :categories_posts, id: false do |t|
      t.belongs_to :category, null: false, foreign_key: true  # Chave estrangeira para Category
      t.belongs_to :post, null: false, foreign_key: true      # Chave estrangeira para Post

      # Índice composto para garantir que a combinação seja única e eficiente
      t.index [ :category_id, :post_id ], unique: true
    end
  end
end
