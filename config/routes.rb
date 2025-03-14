Rails.application.routes.draw do
  # ========================================
  # Rota de saúde (health check)
  # ========================================
  get "up", to: "rails/health#show", as: :rails_health_check

  # ========================================
  # Rotas de Autenticação (Devise)
  # ========================================
  devise_for :users


  # ========================================
  # Rotas para Posts
  # ========================================
  resources :posts do
    resources :comments, only: [ :create, :destroy ]
    resources :likes, only: [ :create, :destroy ]
    collection do
      get "my_posts", to: "posts#my_posts"
    end
  end

  # ========================================
  # Rotas para Usuários
  # ========================================
  resources :users, only: [ :edit, :update ] do
    member do
      delete :destroy
    end
  end

  # ========================================
  # Rota para o Perfil do Usuário
  # ========================================
  resources :users, only: [ :show ] # Exibe o perfil do usuário

  # ========================================
  # Rotas de Categorias e Tags
  # ========================================
  resources :categories, only: [ :show ] # Apenas visualização de categorias
  resources :tags, only: [ :show ]       # Apenas visualização de tags

  # ========================================
  # Rota Raiz (Página Inicial)
  # ========================================
  root "initial_page#index" # Ou root 'posts#index', dependendo do comportamento desejado

  # ========================================
  # Rota para o Perfil do Usuário (duplicada do 'users/show')
  # ========================================
  # Rota personalizada para exibir os posts do usuário logado
  get "/my_posts", to: "posts#my_posts", as: "my_posts"
end
