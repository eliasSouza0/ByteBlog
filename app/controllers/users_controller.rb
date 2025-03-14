class UsersController < ApplicationController
  # Garante que o usuário esteja autenticado antes de acessar qualquer ação do controller
  before_action :authenticate_user!

  # Ação para exibir o formulário de edição do perfil
  def edit
    # O perfil do usuário atual é carregado para edição
    @user = current_user
  end

  # Ação para atualizar as informações do perfil do usuário
  def update
    # O perfil do usuário atual é carregado para atualização
    @user = current_user

    # Tenta atualizar os dados do usuário com os parâmetros permitidos
    if @user.update(user_params)
      # Se a atualização for bem-sucedida, redireciona para a página do usuário com uma mensagem de sucesso
      redirect_to user_path(@user), notice: "Perfil atualizado com sucesso."
    else
      # Caso a atualização falhe, mantém o formulário de edição aberto para o usuário tentar novamente
      render :edit
    end
  end

  # Ação para excluir a conta do usuário
  def destroy
    # O perfil do usuário atual é carregado para exclusão
    @user = current_user

    # Exclui o usuário da base de dados
    @user.destroy

    # Redireciona para a página inicial com uma mensagem de sucesso após a exclusão
    redirect_to root_path, notice: "Sua conta foi excluída com sucesso."
  end

  private

  # Define os parâmetros permitidos para atualização do usuário
  def user_params
    # Permite somente os parâmetros de nome e e-mail
    params.require(:user).permit(:name, :email)
  end
end
