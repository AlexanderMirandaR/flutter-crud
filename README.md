# CRUD App - Desafio Final Mobile II

Aplicação Flutter com CRUD completo para gerenciamento de **Clientes** e **Produtos**, integrada com backend Node.js/Express e banco de dados MySQL.

## 📋 Índice

- [Sobre o Projeto](#sobre-o-projeto)
- [Estrutura de Pastas](#estrutura-de-pastas)
- [Tecnologias Utilizadas](#tecnologias-utilizadas)
- [Pré-requisitos](#pré-requisitos)
- [Instalação e Configuração](#instalação-e-configuração)
- [Executando o Projeto](#executando-o-projeto)
- [Arquitetura do Projeto](#arquitetura-do-projeto)
- [Endpoints da API](#endpoints-da-api)
- [Funcionalidades](#funcionalidades)

---

## 📱 Sobre o Projeto

Este projeto foi desenvolvido como Desafio Final da disciplina de Desenvolvimento Mobile II. A aplicação permite realizar operações CRUD (Create, Read, Update, Delete) nas seguintes entidades:

- **Clientes**: id, nome, sobrenome, email, idade, foto
- **Produtos**: id, nome, descricao, preco, data_atualizado

---

## 📁 Estrutura de Pastas

```
flutter_crud_app/
├── lib/
│   ├── main.dart                    # Ponto de entrada da aplicação
│   ├── models/
│   │   ├── client.dart              # Modelo de Cliente
│   │   ├── client_dao.dart          # Interface DAO de Cliente
│   │   ├── client_dao_impl.dart     # Implementação DAO (HTTP)
│   │   ├── product.dart             # Modelo de Produto
│   │   ├── product_dao.dart         # Interface DAO de Produto
│   │   ├── product_dao_impl.dart    # Implementação DAO (HTTP)
│   │   └── exception.dart           # Classe de exceção personalizada
│   ├── services/
│   │   ├── client_service.dart      # Serviço com validações de Cliente
│   │   └── product_service.dart     # Serviço com validações de Produto
│   ├── providers/
│   │   ├── client_provider.dart     # Provider de Cliente
│   │   └── product_provider.dart    # Provider de Produto
│   └── pages/
│       ├── home_page.dart           # Tela inicial
│       ├── client_list_page.dart    # Lista de clientes
│       ├── client_form_page.dart    # Formulário de cliente
│       ├── product_list_page.dart   # Lista de produtos
│       └── product_form_page.dart   # Formulário de produto
├── backend/
│   ├── server.js                    # Servidor Express
│   ├── package.json                 # Dependências do backend
│   ├── .env.example                 # Exemplo de configuração
│   └── scripts/
│       ├── dbCreation.sql           # Script de criação do banco
│       └── dbInsert.sql             # Script de dados iniciais
├── pubspec.yaml                     # Dependências do Flutter
└── README.md                        # Este arquivo
```

---

## 🛠 Tecnologias Utilizadas

### Frontend (Flutter)
- Flutter 3.x
- Dart
- Provider (gerenciamento de estado)
- HTTP (requisições REST)

### Backend
- Node.js
- Express.js
- MySQL2
- CORS
- Dotenv

### Banco de Dados
- MySQL 8.x

---

## ⚙️ Pré-requisitos

Antes de começar, você precisa ter instalado:

1. **Flutter SDK** (versão 3.0 ou superior)
   - [Guia de instalação](https://docs.flutter.dev/get-started/install)

2. **Node.js** (versão 18 ou superior)
   - [Download Node.js](https://nodejs.org/)

3. **MySQL** (versão 8.x)
   - [Download MySQL](https://dev.mysql.com/downloads/)

4. **Android Studio** ou **VS Code** com extensões Flutter

5. **Emulador Android**, dispositivo físico ou Navegador Chrome

---

## 🚀 Instalação e Configuração

### 1. Configurar o Banco de Dados

```bash
# Acesse o MySQL
mysql -u root -p

# Execute o script de criação
source backend/scripts/dbCreation.sql

# Execute o script de dados iniciais (opcional)
source backend/scripts/dbInsert.sql
```

### 2. Configurar o Backend

```bash
# Entre na pasta do backend
cd backend

# Copie o arquivo de configuração
cp .env.example .env

# Edite o arquivo .env com suas credenciais
# DB_HOST=localhost
# DB_USER=root
# DB_PASSWORD=sua_senha
# DB_NAME=crud_app

# Instale as dependências
npm install
```

### 3. Configurar o Flutter

```bash
# Volte para a pasta raiz
cd ..

# Instale as dependências do Flutter
flutter pub get
```

### 4. Configurar URL do Backend (se necessário)

Se você estiver usando um dispositivo físico ou IP diferente, edite os arquivos:
- `lib/models/client_dao_impl.dart`
- `lib/models/product_dao_impl.dart`

Altere a constante `baseUrl` para o IP correto:
```dart
// Para emulador Android
static const String baseUrl = 'http://10.0.2.2:3000';

// Para dispositivo físico (use o IP da sua máquina)
static const String baseUrl = 'http://192.168.x.x:3000';

// Para rodar no Chrome (Flutter Web)
static const String baseUrl = 'http://localhost:3000';
```

---

## ▶️ Executando o Projeto

### 1. Iniciar o Backend

```bash
cd backend
npm start
```

O servidor estará rodando em `http://localhost:3000`

### 2. Iniciar o Flutter

```bash
# Em outro terminal, na pasta raiz
flutter run

# Em outro terminal, na pasta raiz, para rodar no navegador
flutter run -d chrome

```

---

## 🏗 Arquitetura do Projeto

O projeto segue uma arquitetura em camadas:

```
┌─────────────────────────────────────────────┐
│                   UI (Pages)                 │
│    HomePage, ClientListPage, ProductListPage │
└─────────────────────┬───────────────────────┘
                      │
┌─────────────────────▼───────────────────────┐
│               Providers                      │
│      ClientProvider, ProductProvider         │
│   (Gerenciamento de estado com Provider)     │
└─────────────────────┬───────────────────────┘
                      │
┌─────────────────────▼───────────────────────┐
│                Services                      │
│      ClientService, ProductService           │
│      (Validações e regras de negócio)        │
└─────────────────────┬───────────────────────┘
                      │
┌─────────────────────▼───────────────────────┐
│                   DAO                        │
│    ClientDAOMySQL, ProductDAOMySQL           │
│      (Acesso a dados via HTTP)               │
└─────────────────────┬───────────────────────┘
                      │
                      │ HTTP (GET, POST, PUT, DELETE)
                      │
┌─────────────────────▼───────────────────────┐
│            Backend (Node.js/Express)         │
│              API RESTful                     │
└─────────────────────┬───────────────────────┘
                      │
┌─────────────────────▼───────────────────────┐
│              Banco de Dados                  │
│                  MySQL                       │
└─────────────────────────────────────────────┘
```

---

## 🔌 Endpoints da API

### Clientes

| Método | Endpoint | Descrição |
|--------|----------|-----------|
| GET | `/clientes` | Lista todos os clientes |
| GET | `/clientes/:id` | Busca cliente por ID |
| POST | `/clientes` | Cria novo cliente |
| PUT | `/clientes` | Atualiza cliente existente |
| DELETE | `/clientes/:id` | Remove cliente |

### Produtos

| Método | Endpoint | Descrição |
|--------|----------|-----------|
| GET | `/produtos` | Lista todos os produtos |
| GET | `/produtos/:id` | Busca produto por ID |
| POST | `/produtos` | Cria novo produto |
| PUT | `/produtos` | Atualiza produto existente |
| DELETE | `/produtos/:id` | Remove produto |

---

## ✨ Funcionalidades

### Telas
1. **Tela Inicial (Home)**: Navegação para Clientes e Produtos
2. **Lista de Clientes**: Visualização, edição e exclusão
3. **Lista de Produtos**: Visualização, edição e exclusão
4. **Formulário de Cliente**: Cadastro e edição com validações
5. **Formulário de Produto**: Cadastro e edição com validações

### Validações
- Nome e sobrenome: mínimo 3 caracteres
- Email: formato válido com @
- Idade: entre 1 e 150
- Preço: maior que 0

### Feedback ao Usuário
- Mensagens de sucesso (SnackBar verde)
- Mensagens de erro (SnackBar vermelho)
- Confirmação antes de excluir
- Indicador de carregamento

---

## 👨‍💻 Autor

Alexander Miranda Ribeiro

---

## 📄 Licença

Este projeto é de uso acadêmico.
