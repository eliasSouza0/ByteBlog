class PostsController < ApplicationController
  # Garante que o usuário esteja autenticado para ações como: new, create, edit, update, destroy e my_posts
  before_action :authenticate_user!, only: [ :new, :create, :edit, :update, :destroy, :my_posts ]

  # Define o método 'set_post' como um before_action para carregar o post antes das ações edit e update
  before_action :set_post, only: [ :edit, :update ]

  # Ação responsável por exibir todos os posts do usuário logado
  def index
      if user_signed_in?            # Se o usuário estiver logado
        @user = current_user        # Encontra o usuário logado
        @posts = @user.posts        # Exibe apenas os posts do usuário logado
      else
        @posts = Post.all           # Exibe todos os posts para visitantes
      end


    @posts = Post.includes(:user).all    # Eager loading dos usuários para evitar a consulta N+1


      @categories = Category.all
      @tags = Tag.all

    # Obtém todas as tags disponíveis no sistema
  end

  # Ação que exibe os posts do usuário logado, ordenados pela data de criação (descendente)
  def my_posts
    # O usuário já está autenticado, então obtém os posts do usuário atual
    @posts = current_user.posts.order(created_at: :desc)  # Ordena os posts pela data de criação, do mais recente ao mais antigo
  end

  # Ação para exibir o formulário de criação de um novo post
  def new
    @post = Post.new  # Cria uma instância de um novo post, sem dados iniciais
  end

  # Ação para criar um novo post no banco de dados
  def create
    @post = current_user.posts.new(post_params)  # Cria um novo post associado ao usuário logado

    if @post.save  # Se o post for salvo com sucesso
      # Associa o post a categorias selecionadas (caso existam)
      @post.categories << Category.find(params[:category_ids]) if params[:category_ids]
      # Associa o post a tags selecionadas (caso existam)
      @post.tags << Tag.find(params[:tag_ids]) if params[:tag_ids]

      redirect_to @post, notice: "Post criado com sucesso!"  # Redireciona para o post recém-criado com sucesso
    else
      render :new  # Se ocorrer algum erro ao salvar, renderiza novamente o formulário de criação
    end
  end

  # Ação para exibir um post específico
  def show
    @post = Post.find(params[:id])  # Encontra o post com o ID especificado

    # Se não encontrar o post, será redirecionado com uma mensagem de erro
    redirect_to posts_path, alert: "Post não encontrado!" if @post.nil?
  end


  # Ação para excluir um post
  def destroy
    puts "acão destroy requisitada"
    @post = Post.find(params[:id])  # Encontra o post que será excluído

    if @post.user == current_user
      @post.destroy
      flash[:notice] = "Post excluído com sucesso."
      redirect_to posts_path # Redireciona para a lista de posts
    else
      flash[:alert] = "Você não tem permissão para excluir este post."
      redirect_to post_path(@post)

    end
  end


  # Ação para exibir o formulário de edição de um post
  def edit
    # Se o post não existir ou não pertencer ao usuário logado, exibe a página 404
    render file: "#{Rails.root}/public/404.html", status: :not_found if @post.nil?
  end

  # Ação para atualizar um post existente
  def update
    if @post.update(post_params)  # Se o post for atualizado com sucesso
      redirect_to my_posts_path, notice: "Post atualizado com sucesso!"  # Redireciona para a página de posts do usuário
    else
      flash[:alert] = "Erro ao atualizar o post!"  # Exibe uma mensagem de alerta caso ocorra erro
      render :edit  # Se houver erro, renderiza o formulário de edição novamente
    end
  end

  private

  # Permite apenas os parâmetros necessários para criação/atualização de posts
  def post_params
    params.require(:post).permit(:title, :description, :content)  # Permite título, descrição e conteúdo para o post
  end

  # Método para buscar o post específico para as ações edit e update
  def set_post
    # Encontra o post que pertence ao usuário logado, usando o ID do post
    @post = current_user.posts.find_by(id: params[:id])
    # Se o post não existir ou não pertencer ao usuário, redireciona para a página dos posts com mensagem de erro
    redirect_to my_posts_path, alert: "Acesso negado!" if @post.nil?
  end
end
