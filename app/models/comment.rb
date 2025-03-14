class Comment < ApplicationRecord
  # Associações

  belongs_to :user  # Um comentário pertence a um usuário
  belongs_to :post  # Um comentário pertence a um post


  # Validações

  validates :content, presence: true, length: { minimum: 5 }   # Garante que o conteúdo do comentário seja obrigatório
  validates :user, presence: true       # Garante que o comentário esteja associado a um usuário
  validates :post, presence: true       # Garante que o comentário esteja associado a um post
end
