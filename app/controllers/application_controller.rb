class ApplicationController < ActionController::Base
  # Callbacks:
  before_action :authenticate_user!, unless: :public_page?                          # Exige autenticação para todas as ações, exceto as páginas definidas como públicas.
  before_action :configure_permitted_parameters, if: :devise_controller?            # Configura parâmetros adicionais para o Devise (name e username) em controllers de autenticação.

  # Redireciona usuários autenticados que tentam acessar páginas de login/registro.
  before_action :redirect_if_authenticated, if: -> { devise_controller? && (controller_name == "sessions" || controller_name == "registrations") }, only: [ :new, :create ]

  protected

  # Método: Configura os parâmetros permitidos pelo Devise no registro e atualização de conta.
  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(:sign_up, keys: [ :name, :username ])
    devise_parameter_sanitizer.permit(:account_update, keys: [ :name, :username ])
  end

  # Método: Redireciona usuários autenticados que tentam acessar páginas de login/registro.
  def redirect_if_authenticated
    if user_signed_in? && !public_page?
      redirect_to root_path, alert: "Você já está logado!"
    end
  end

  private

  # Método: Define quais páginas podem ser acessadas sem autenticação.
  def public_page?
    # Lista de controllers e ações que são públicas
    public_controllers = {
      "initial_page" => [ "index" ],  # Ação 'index' do controller 'initial_page' é pública
      "posts" => [ "index", "show" ]  # Exemplo: Ações 'index' e 'show' do controller 'posts' são públicas
    }
    public_controllers[controller_name]&.include?(action_name) || false
  end

  # Método: Define para onde o usuário será redirecionado após logout.
  def after_sign_out_path_for(_resource_or_scope)
    root_path # Redireciona para a página inicial
  end

  # Método: Define para onde o usuário será redirecionado após login bem-sucedido.
  def after_sign_in_path_for(resource)
    flash[:notice] = I18n.t("auth.welcome", name: resource.name) # Exibe mensagem de boas-vindas
    root_path # Redireciona para a página inicial
  end
end
