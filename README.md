# Posts App

Aplicativo Flutter desenvolvido como teste técnico para a vaga de Desenvolvedor Flutter.

## Como rodar

```bash
flutter pub get
flutter run
```

## Arquitetura

O projeto segue arquitetura em camadas com separação estrita de responsabilidades:

- **domain/** — entidades puras e contratos abstratos. Não depende de nenhuma outra camada.
- **data/** — modelos, datasources (HTTP e cache) e implementação dos repositórios.
- **presentation/** — pages, viewmodels com `ValueNotifier` e widgets reutilizáveis.
- **core/** — `Failure` e `AppHttpClient` compartilhados entre as camadas.

Injeção de dependência manual no `main.dart`, sem pacote de DI externo.

## Funcionalidades

- [x] Lista de posts consumida de `jsonplaceholder.typicode.com/posts`
- [x] Estados de loading, erro e lista vazia tratados na UI
- [x] Formulário de cadastro com validação (título obrigatório/máx 100 e descrição obrigatória/máx 500)
- [x] Novo post adicionado ao topo da lista após cadastro
- [x] Tela de detalhes ao tocar em um post (id, título e body)
- [x] Cache com SharedPreferences — estratégia Network-First com fallback

## Diferenciais implementados

- **Tela de detalhes** com id, título e body do post
- **Cache local** com SharedPreferences (Network-First: tenta rede primeiro, fallback para cache em falha)
- **Testes unitários** para `PostViewModel` (loadPosts e createPost)

## Estrutura de pastas

```
lib/
  main.dart
  presentation/
    pages/          # PostListPage, PostFormPage, PostDetailPage
    viewmodels/     # PostViewModel + PostState
    widgets/        # PostListItem
  domain/
    entities/       # Post
    repositories/   # PostRepository (abstract)
  data/
    models/         # PostModel (fromJson/toJson/toEntity)
    datasources/    # PostRemoteDatasource, PostLocalDatasource
    repositories/   # PostRepositoryImpl
  core/
    errors/         # Failure
    network/        # AppHttpClient
```
