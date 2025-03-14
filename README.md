# 📝 **ByteBlog**  

![ByteBlog Screenshot](docs/assets/byteblog.png)  

ByteBlog é um **blog open source** desenvolvido com **Ruby on Rails**, focado em desenvolvedores iniciantes que querem aprender sobre criação de aplicações web. O projeto permite a **criação e gerenciamento de posts**, além de contar com um **sistema de autenticação e comentários** para interatividade entre os usuários, algumas funcionalidades não foram implementadas ainda, então fique a vontade para contribuir com o que tiver vontade. O objetivo deste projeto é apenas para fins de estudo.  

O código do ByteBlog é bem documentado, contendo **comentários explicativos** para facilitar a compreensão. 🚀  

---

## ⚙️ **Ferramentas Utilizadas**

- **Linguagem:** Ruby 3.4.2
- **Framework:** Ruby on Rails 7.2.2
- **Banco de Dados:** PostgreSQL 16.8
- **Cache:** Redis
- **Background Jobs:** Sidekiq
- **Testes:** RSpec, Capybara
- **CI/CD:** GitHub Actions, Heroku
- **Controle de Versão:** Git
- **Frontend:** HTML, CSS, Bootstrap
- **Editor:** Visual Studio Code
- **Sistema Operacional:** Linux

---

## 🌟 **Principais Funcionalidades**  

### 🤝 **Autenticação de Usuários**  
✅ Login e Registro de usuários  
✅ Recuperação de senha via e-mail  

### 📝 **Gerenciamento de Postagens**  
✅ Criar posts com título, descrição e conteúdo  
✅ Editar e excluir posts  
✅ Organizar posts por **categorias** e **tags**  

### 💬 **Sistema de Comentários (planejado)**  
✅ Usuários podem comentar nos posts  
✅ Notificação para o autor do post quando um comentário for feito  
✅ Moderação de comentários (planejado)  

### 🔒 **Painel do Usuário (planejado)**  
✅ Perfil do usuário (nome, e-mail, foto de perfil)  
✅ Histórico de posts publicados  

### 🎨 **Design e Acessibilidade**  
✅ **Desenvolvimento focado apenas para desktop** no momento  
✅ Boas práticas de acessibilidade (contraste adequado, navegação via teclado)  

---

## 🚀 **Como Executar o ByteBlog Localmente**  

### **1️⃣ Clonar o Repositório**  

```bash
git clone https://github.com/eliasSouza0/byteblog.git
cd byteblog
```

### **2️⃣ Instalar Dependências**  

```bash
bundle install
```

### **3️⃣ Configurar o Banco de Dados**  

1. Certifique-se de que o **PostgreSQL** está instalado e rodando na sua máquina.  
2. Ajuste o arquivo `config/database.yml`, se necessário.  
3. Execute os comandos:  

```bash
rails db:create
rails db:migrate
```

### **4️⃣ Iniciar o Servidor**  

```bash
rails server
```

Acesse o projeto no navegador em **[http://localhost:3000](http://localhost:3000)**. 🚀  

---

## ✅ **Testes Automatizado (planejado)**  

O ByteBlog utiliza **RSpec** e **Capybara** para testes. Para rodá-los, use:  

```bash
bundle exec rspec
```

---

## 🏆 **Contribuindo para o ByteBlog**  

O ByteBlog é um **projeto open source**, e qualquer contribuição é bem-vinda! 🎉  

### **Como Contribuir?**  

1. **Faça um Fork** do repositório:  
   - Clique no botão "Fork" no topo da página do repositório para criar uma cópia do projeto no seu GitHub.  

2. **Clone o repositório para sua máquina**:  

   ```bash
   git clone https://github.com/eliasSouza0/byteblog.git
   cd byteblog
   ```

3. **Crie uma nova branch para sua funcionalidade**:  

   ```bash
   git checkout -b minha-feature
   ```

4. **Faça as alterações e adicione comentários explicativos** no código para facilitar a revisão.  

5. **Faça commit das suas mudanças**:  

   ```bash
   git commit -m "Adiciona nova funcionalidade X"
   ```

6. **Envie para o GitHub**:  

   ```bash
   git push origin minha-feature
   ```

7. **Crie um Pull Request** no repositório original.  

📌 **Dicas para Contribuir:**  
✅ Escreva código bem comentado e organizado.  
✅ Siga as melhores práticas do Ruby on Rails.  
✅ Caso adicione uma nova funcionalidade, inclua testes no RSpec.  

---

## 🌍 **Deploy no Heroku (planejado, ainda não foi implementado)**  

Para fazer o deploy no **Heroku**, siga os passos abaixo:  

```bash
heroku login
heroku create byteblog
git push heroku master
heroku run rails db:migrate
heroku open
```

---

## 💼 **Licença**  

ByteBlog é um **projeto open source**, licenciado sob a licença **MIT**.  

Isso significa que qualquer pessoa pode usar, modificar e distribuir o código livremente, desde que os créditos sejam mantidos.  

Confira o arquivo **LICENSE** para mais detalhes.  

