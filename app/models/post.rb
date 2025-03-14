class Post < ApplicationRecord
  # Validações

  validates :user, presence: true  # Validação: Garante que cada post pertença a um usuário
  validates_presence_of :title, :description, :content # Garante que título, descrição e conteúdo sejam obrigatórios
  validates :title, length: { maximum: 100 } # Limita o título a 100 caracteres
  validates :description, length: { maximum: 300 } # Limita a descrição a 300 caracteres
  validates :content, length: { maximum: 5000 } # Limita o conteúdo a 5000 caracteres
  validates :title, uniqueness: true # Garante que o título seja único

  # Associações

  belongs_to :user  # Um post pertence a um usuário
  has_and_belongs_to_many :categories  # Relacionamento many-to-many com categorias
  has_and_belongs_to_many :tags  # Relacionamento many-to-many com tags
  has_many :comments, dependent: :destroy  # Um post pode ter muitos comentários
end
