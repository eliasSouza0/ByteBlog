class InitialPageController < ApplicationController
  before_action :redirect_if_authenticated, only: [ :index ]

  def index
    # Carrega os posts com paginação (10 posts por página, ordenados por criação)
    @posts = Post.includes(:user).order(created_at: :desc).limit(10)

    # Carrega usuários em destaque (exemplo: até 5 usuários, ordenados alfabeticamente)
    @featured_users = User.order(:username).limit(5)
  end
end
