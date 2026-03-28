# Contratos de Roteamento e UI Flow

Dado que a aplicação não possui interfaces externas reais (API REST / GraphQL), este contrato delineia os caminhos de uso (UI Contracts) entre as telas da aplicação.

## `LoginScreen`
- **Input**: Usuário (String) e Senha (String).
- **Output**: Transmissão segura para `HomeScreen` usando `pushAndRemoveUntil` se a combinação for `admin`/`admin`.

## `HomeScreen`
- **Lifecycle**: Busca a lista instanciada pelo `StorageService` em `initState()`.
- **Output**: Rende uma listagem de itens contendo `Checkbox`, Ícones para "Delete" e "Edit".
- **Navigation (Create)**: Abre o `TaskFormScreen` em modo Nulo (criação vazia).
- **Navigation (Edit)**: Abre o `TaskFormScreen` fornecendo um Model Task preexistente.

## `TaskFormScreen`
- **Input (Optional)**: Objeto `Task`.
- **Validação Embutida**: Título > 1 Caractere de texto não nulo.
- **Output**: Um Future contendo a nova ou alterada `Task` caso o fluxo retorne `pop(Task)`, e a HomeScreen repersiste/engatilha o setState. Alternativamente o Form salva localmente e avisa o fechamento, o `HomeScreen` reagrupa e carrega do disco de novo.
