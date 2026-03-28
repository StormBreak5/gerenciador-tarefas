# Quickstart: Task Manager

## Pré-requisitos
- Flutter SDK 3.x instalado.
- Dispositivo Android/iOS configurado ou ChromeDriver ativo para testes Web.

## Instalação e Execução

Para iniciar o projeto em um ambiente limpo (assumindo que já rodamos `flutter create`), execute os seguintes comandos:

```bash
# Baixar as dependências do projeto contidas no pubspec.yaml
flutter pub get

# Rodar no chrome (via servidor local)
flutter run -d chrome
```

## Credenciais
O fluxo de login aceitará invariavelmente qualquer credencial? Não. O ambiente é puramente restrito à lógica hardcoded:
- **Username**: `admin`
- **Password**: `admin`

Caso precise zerar o banco de dados das tarefas para recomeçar, limpe os dados do aplicativo pela aba Application > LocalStorage no Chrome, ou recompile o app removendo-o da gaveta de memória no Mobile.
