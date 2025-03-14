class CreatePostsTagsJoinTable < ActiveRecord::Migration[7.2]
  def change
    create_table :posts_tags, id: false do |t|
      t.belongs_to :post, null: false, foreign_key: true   # Chave estrangeira para Post
      t.belongs_to :tag, null: false, foreign_key: true    # Chave estrangeira para Tag

      # Índice composto para garantir que a combinação seja única e eficiente
      t.index [ :post_id, :tag_id ], unique: true
    end
  end
end
