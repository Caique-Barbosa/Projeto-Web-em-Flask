# Sistema Web Flask MVC

Projeto acadêmico desenvolvido em **Python** com **Flask**, aplicando a arquitetura **MVC** (*Model-View-Controller*), mapeamento objeto-relacional com **SQLAlchemy**, banco de dados **MySQL** e renderização de páginas com **Jinja2**.

## Funcionalidades
- **Cadastro, login e logout** de usuários com gerenciamento de sessão e mensagens *flash*.
- **Perfil de usuário** exibindo dados da conta autenticada.
- **Controle de acesso por perfil (RBAC)** com listagem de usuários restrita a administradores.
- **Estrutura modular** separando configuração, modelos (*Models*), rotas/regras (*Controllers* via *Blueprints*) e interfaces (*Views*).

## Estrutura do Projeto
- `app/__init__.py`: *Application Factory* (`create_app`), inicialização do SQLAlchemy e registro de *Blueprints*.
- `app/config.py`: leitura de variáveis de ambiente via `python-dotenv`.
- `app/models/user.py`: modelo relacional `User` (`usuarios`).
- `app/controllers/`: rotas e lógica de autenticação (`auth_controller.py`), usuário (`user_controller.py`) e administração (`admin_controller.py`).
- `app/templates/`: templates HTML com herança Jinja2 (`base.html`, `index.html`, `login.html`, `cadastro.html`, `perfil.html`, `admin_lista.html`).
- `app/static/style.css`: estilos da aplicação.
- `run.py`: ponto de entrada que cria as tabelas e inicia o servidor.

## Como Executar Localmente

### 1. Banco de dados MySQL
1. Instale o **MySQL Server 8.x** e deixe o serviço rodando na porta `3306`.
2. Crie o banco, a tabela `usuarios` e os usuários de exemplo executando o script do guia (pelo MySQL Workbench ou pelo terminal):
   ```bash
   mysql -u root -p < database/schema.sql
   ```
   Usuários criados pelo script:

   | E-mail | Senha | Tipo |
   |---|---|---|
   | `admin@email.com` | `admin123` | admin |
   | `marlon@email.com` | `senha123` | comum |

### 2. Variáveis de ambiente
Copie `.env.example` para `.env` na raiz do projeto e ajuste a senha do MySQL:
```env
SECRET_KEY=sua_chave_secreta_super_segura_123
DATABASE_URL=mysql+pymysql://root:SUA_SENHA@localhost:3306/meu_banco_flask
```

### 3. Ambiente virtual e dependências
```bash
python -m venv venv
.\venv\Scripts\Activate.ps1       # Windows PowerShell
source venv/bin/activate          # Linux / macOS
pip install -r requirements.txt
```
> O pacote `cryptography` é necessário para o PyMySQL autenticar no MySQL 8 (`caching_sha2_password`).

### 4. Executar
```bash
python run.py
```
Acesse http://127.0.0.1:5000. O `run.py` executa `db.create_all()`, então a tabela também é criada automaticamente se ainda não existir (o banco `meu_banco_flask` precisa existir).
