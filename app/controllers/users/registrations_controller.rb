# frozen_string_literal: true

class Users::RegistrationsController < Devise::RegistrationsController
  # Adiciona o parâmetro 'name' aos parâmetros permitidos
  before_action :configure_permitted_parameters, if: :devise_controller?

  protected

  # Adiciona o 'name' e o 'UserName' à lista de parâmetros permitidos no Devise
  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(:sign_up, keys: [ :name, :username ])
    devise_parameter_sanitizer.permit(:account_update, keys: [ :name, :username ])
  end

  def after_sign_in_path_for(resource)
    root_path         # Direciona o usuário para a página principal ou qualquer outra página que você desejar
  end
end
