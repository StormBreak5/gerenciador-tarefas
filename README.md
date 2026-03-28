# Gerenciador de Tarefas (Flutter) 📱✅

Um aplicativo minimalista e rápido para gerenciamento de tarefas, construído com Flutter. O foca principal do projeto é demonstrar a montagem de fluxos com estado local e controle de roteamento protegido em uma aplicação offline.

## Funcionalidades Principais 🌟

- **Mock de Autenticação**: Tela de login restritiva para acesso à listagem de tarefas (Use as credenciais `admin` / `admin`).
- **Controle de Rotas (Protegidas)**: Regras que impedem que o usuário deslogado visualize a área interna ou retorne usando o histórico de rota do sistema.
- **Gerenciador de Estado Local**: Uso fluido do `setState` juntamente com persistência transiente nativa de dispositivos sem depender de bibliotecas externas de gerenciamento (Minimalist footprint).
- **CRUD Completo Offline**:
  - **Read**: Listagem de tarefas dinâmicas usando `ListView`.
  - **Create/Update**: Painel de edição e criação de itens reaproveitável, contendo validações de segurança embutidas.
  - **Status Check**: Status iterativo `[x] Feito` com resposta em tempo real.
  - **Delete Confirms**: Barreiras visuais via `AlertDialog` para garantir exclusões intencionais.
- **Persistência Total**: Todo dado escrito no app é salvo na instância do dispositivo por meio da integração do padrão JSON serializado gravado com `shared_preferences`.

## Tecnologias 💻

- **Framework**: `Flutter` (versão SDK compatível com Dart >=3.0)
- **Dependencies Principais**:
  - `shared_preferences: ^2.x.x` (LocalStorage multiplataforma)

## Como Executar o Projeto 🚀

1. **Pré-requisitos**: Certifique-se de que possui o [Flutter SDK](https://docs.flutter.dev/get-started/install) instalado no ambiente e configurado (execute `flutter doctor` caso tenha dúvidas).

2. Instale as dependências:
   ```bash
   flutter pub get
   ```

3. Gire o aplicativo no emulador local, device físico ou simplesmente no `Chrome` para visualizar de imediato:
   ```bash
   flutter run -d chrome
   ```
*(**Nota de Credenciais**: Digite `admin` nos campos de usuário e senha na tela inicial).*

## Estrutura do App 🗂️

- `lib/models/`: Declarações de interface dos modelos de dados (`Task`).
- `lib/services/`: Toda a lógica de leitura / serialização de e para a memória / disco externo.
- `lib/screens/`: Camadas que reagem a alteração de dados do usuário e injetam renderizações (Login, Home, Formulário de Edição).

---
*Este aplicativo foi gerado por especificações rigorosas visando aderir fielmente às regras primárias de clean UI e restrições simples utilizando arquitetura natural Flutter sem sobrecarga de plugins.*
