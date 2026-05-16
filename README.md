# Gerenciador de Tarefas Full-Stack

Um aplicativo de Gerenciador de Tarefas modernizado, composto por um Backend em Node.js (Docker) e um Frontend em Flutter com gerenciamento de estado e autenticação.

## Tecnologias Utilizadas

**Frontend (Flutter):**
- Autenticação e requisições à API (`dio`)
- Roteamento e Guards (`go_router`)
- Armazenamento Seguro de Tokens (`flutter_secure_storage`)
- Decodificação de JWT (`jwt_decoder`)

**Backend (Node.js):**
- API RESTful (`express`)
- Hash de senhas (`bcrypt`)
- Autenticação com Tokens (`jsonwebtoken`)
- Banco de Dados (`pg`)

**Infraestrutura:**
- Banco de Dados PostgreSQL conteinerizado
- Docker e Docker Compose

---

## Como Executar o Projeto

Siga as etapas abaixo para iniciar primeiro o Backend e o Banco de Dados e, em seguida, o aplicativo Flutter.

### 1. Iniciar a Infraestrutura (Backend + DB)

Você precisa ter o [Docker](https://www.docker.com/) e o Docker Compose instalados na sua máquina.

1. Abra um terminal na raiz do projeto (`gerenciador-tarefas`).
2. Acesse a pasta do backend:
   ```bash
   cd backend
   ```
3. Suba os containers usando o Docker Compose:
   ```bash
   docker compose up -d
   ```
4. Verifique se os containers `taskmanager_db` (Postgres) e `taskmanager_api` (Node) estão rodando:
   ```bash
   docker ps
   ```
*Nota: A tabela de usuários e tarefas é criada automaticamente. Um usuário demo padrão já é inserido no banco: `demo@exemplo.com` (senha: `123456`).*

### 2. Iniciar o Frontend (Flutter)

1. Volte para o diretório raiz do projeto Flutter:
   ```bash
   cd ..
   ```
2. Instale as dependências atualizadas do projeto:
   ```bash
   flutter pub get
   ```
3. Execute o aplicativo no modo de sua preferência (recomendado: Chrome/Edge para Web ou simulador Mobile):
   ```bash
   flutter run
   ```

### 3. Teste Manual
- Na tela de login, insira o usuário `demo@exemplo.com` e senha `123456`.
- O aplicativo irá armazenar seu Token de acesso localmente de forma segura.
- Adicione, edite ou exclua tarefas. Atualize o navegador ou faça Hot Restart no app (`R` no terminal) e veja que você continuará logado, graças à integração do Token de Segurança (`StorageService`) com o gerenciador de rotas (`GoRouter`).
