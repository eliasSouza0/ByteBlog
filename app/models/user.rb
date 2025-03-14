class User < ApplicationRecord
    # Include default devise modules. Others available are:
    # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable


    # Associações
    has_many :posts, dependent: :destroy  # Um usuário pode ter muitos posts
    has_many :comments, dependent: :destroy  # Um usuário pode fazer muitos comentários

    # Associações many-to-many
    has_and_belongs_to_many :categories  # Relacionamento many-to-many com categorias
    has_and_belongs_to_many :tags  # Relacionamento many-to-many com tags


    # Validações
    validates :name, presence: true
    validates :username, presence: true, uniqueness: { case_sensitive: false }
    validates :email, presence: true, uniqueness: { case_sensitive: false }       # Validação para email

    # Devise modules
    devise :database_authenticatable, :registerable, :recoverable, :rememberable, :validatable

    # Callback para salvar username em minúsculas
    before_save :downcase_username

    private

    # Método: Converte o username para minúsculas antes de salvar
    def downcase_username
      self.username = username.downcase if username.present?
    end
end
