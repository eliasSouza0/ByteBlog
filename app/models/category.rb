class Category < ApplicationRecord
  # Associações
  has_and_belongs_to_many :posts  # Relacionamento many-to-many com posts
  has_and_belongs_to_many :users  # Relacionamento many-to-many com usuários


  # Validações
  validates :name, presence: true, uniqueness: true  # Validação para garantir que o nome da categoria seja único e não nulo
end
