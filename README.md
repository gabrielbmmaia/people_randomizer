# People Randomizer 👥

Um aplicativo demonstrativo desenvolvido em Flutter como desafio técnico. O projeto consome a API [Random User Generator](https://randomuser.me/), exibe informações de usuários e permite persisti-los localmente usando um banco de dados NoSQL.

![Flutter Version](https://img.shields.io/badge/Flutter-3.35.2+-blue.svg)
![Dart Version](https://img.shields.io/badge/Dart-3.9.0+-blue.svg)
![License](https://img.shields.io/badge/License-MIT-green.svg)

> 📥 **Download**: O APK para instalação está disponível na seção de [Releases](https://github.com/gabrielbmmaia/people_randomizer/releases) deste repositório.

---

## 🎥 App Overview

https://github.com/user-attachments/assets/04d51410-1eae-4794-ba18-e8c8555c6b0a


## 📸 Screenshots

| Home Page | Details Page | Persistent Page |
|:---:|:---:|:---:|
| <img height="600" alt="Screenshot_20260126_215939" src="https://github.com/user-attachments/assets/bdf9d4af-517c-4bd5-9cc3-584ba48d67cf" /> | <img height="600" alt="Screenshot_20260126_215948" src="https://github.com/user-attachments/assets/6c59cbe2-b0d9-4611-b4c9-49cf08bfb508" /> | <img height="600" alt="Screenshot_20260126_215955" src="https://github.com/user-attachments/assets/588eded0-feec-4fc0-ba5d-356f28a8efa5" /> |

---

## 📱 Visão Geral

O aplicativo foi projetado com foco em **Clean Architecture** e **MVVM**, garantindo escalabilidade, testabilidade e separação de responsabilidades. Ele atende a todos os requisitos do desafio técnico, incluindo atualização automática via `Ticker` e persistência de dados.

### Funcionalidades Principais

1.  **Tela Inicial (`HomePage`)**:
    *   🔄 **Atualização Automática**: Utiliza um `Ticker` para buscar um novo usuário a cada 5 segundos.
    *   💾 **Persistência Imediata**: Usuários buscados são salvos automaticamente no banco de dados local.
    *   📋 **Lista Dinâmica**: Exibe os usuários conforme são carregados.
    *   👆 **Navegação**: Clique em um usuário para ver detalhes ou no ícone da AppBar para ver as pessoas salvas.

2.  **Tela de Detalhes (`DetailsPage`)**:
    *   👤 **Informações Completas**: Exibe foto, nome, email, telefone, endereço, etc.
    *   ⭐ **Gerenciamento de Persistência**: Botão para Salvar/Remover o usuário do banco de dados local.

3.  **Tela de Usuários Persistidos (`PersistentPage`)**:
    *   📚 **Histórico**: Lista todos os usuários salvos localmente.
    *   🗑️ **Remoção**: Permite deletar usuários individualmente ou limpar todos.
    *   🔍 **Filtro**: Opção para ordenar por mais recentes ou mais antigos.

### 🔄 Isar como Single Source of Truth

O banco de dados **Isar** atua como a única fonte de verdade para o estado da aplicação, garantindo consistência entre as telas:
*   **HomePage**: Observa o banco e exibe as pessoas mais recentes. Assim que uma pessoa é salva (mesmo que em background), a lista é atualizada automaticamente.
*   **DetailsPage**: Observa se a pessoa específica existe no banco. Se o usuário salvar/remover a pessoa na lista, o botão e o estado na tela de detalhes reagem instantaneamente.
*   **PersistentPage**: Observa a lista completa.

Ações em qualquer tela refletem imediatamente em todas as outras graças aos `Watchers` do Isar.

---

## 🛠️ Arquitetura e Tecnologias

O projeto segue estritamente os princípios de **Clean Architecture** dividindo o código em camadas:

### Estrutura de Pastas (Feature-based)

```
lib/
├── core/           # Utilitários compartilhados (Erros, DI, Network)
├── features/
│   └── person/     # Funcionalidade principal de Pessoas
│       ├── data/           # Camada de Dados (Repository Impl, Datasources, Models)
│       ├── domain/         # Camada de Domínio (Entities, Usecases, Repository Interface)
│       └── presentation/   # Camada de Apresentação (Pages, Cubits, Widgets)
└── main.dart
```

### Tecnologias Utilizadas

*   **Gerenciamento de Estado**: `flutter_bloc` / `cubit` (Padrão MVVM).
*   **Persistência de Dados**: `isar` (Banco de dados NoSQL extremamente rápido).
    *   **Single Source of Truth**: Dados reativos que sincronizam todas as telas.
*   **Cliente HTTP**: `dio` com `retrofit` para geração de código de API.
*   **Injeção de Dependência**: `get_it`.
*   **Responsividade**: `flutter_screenutil` para garantir pixel perfect em diferentes dispositivos.
*   **JSON/Modelos**: `json_serializable` e `equatable`.
*   **Logs**: `talker_flutter` para monitoramento avançado de erros e requisições.

### Padrões Adotados

*   **Repository Pattern**: Abstrai a fonte de dados (Remote vs Local) do domínio.
*   **UseCases**: Encapsula regras de negócio específicas.

### ⚡ Performance & Boas Práticas

*   **Gerenciamento de Memória**: Todos os `Cubits` são fornecidos via `BlocProvider`, garantindo que sejam fechados (`close`) automaticamente quando o widget sai da árvore.
*   **Streams Seguras**: As `subscriptions` que observam o Isar são gerenciadas internamente nos Cubits e canceladas automaticamente no `close`, prevenindo memory leaks.
*   **Injeção de Dependências**: O `get_it` garante que instâncias singleton (como o banco de dados) sejam criadas apenas uma vez e reutilizadas.

---

## ✅ Cumprimento dos Requisitos Técnicos

| Requisito | Solução Implementada |
| :--- | :--- |
| **Orientação a Objetos** | Uso extensivo de classes, herança (ex: `Failure`), interfaces (Repositories) e abstrações. |
| **JSON Parsing** | `json_serializable` converte JSON da API para Dart Models tipados. |
| **Persistência** | `Isar Database` armazena os objetos localmente. |
| **MVVM** | `Cubit` atua como ViewModel, expondo Estados (`State`) para a UI (`View`). |
| **Repository Strategy** | `PersonRepositoryImpl` orquestra chamadas entre `RemoteDatasource` e `LocalDatasource`. |
| **Ticker** | Implementado no `HomeCubit` para controle preciso de tempo (5s) sincronizado com o frame rate se necessário. |

---

## 🧪 Testes

O projeto possui cobertura de testes unitários abrangente (**100% da feature principal**):

*   **Data**: Testes de Repositório e Datasources (com Mock do Isar e Dio).
*   **Domain**: Testes de todos os UseCases.
*   **Presentation**: Testes dos Cubits (`HomeCubit`, `DetailsCubit`, `PersistentCubit`).

Para executar os testes:
```bash
flutter test
```

---

## 🚀 Como Executar

1.  **Clone o repositório**:
    ```bash
    git clone https://github.com/gabrielbmmaia/people_randomizer.git
    ```
2.  **Instale as dependências**:
    ```bash
    flutter pub get
    ```
3.  **Gere os códigos (opcional, pois já estão no repo)**:
    ```bash
    dart run build_runner build --delete-conflicting-outputs
    ```
4.  **Execute o app**:
    ```bash
    flutter run
    ```

---

## 🎨 UI/UX

O design utiliza uma paleta de cores moderna e tipografia consistente graças ao `EasyTheme` e `Flutter ScreenUtil`.
*   **Fontes**: Inter (Google Fonts).
*   **Responsividade**: Tamanhos definidos relativos à tela garantindo Pixel Perfect.
*   **Animações**:
    *   **Hero**: Transição fluida da foto do perfil entre a lista e a tela de detalhes.
    *   **Transições de Tela**: Navegação suave nativa ou customizada via `go_router`.
*   **Feedback Tátil**: Uso de `HapticFeedback` em ações importantes (como salvar/deletar e atualizar lista) para melhorar a experiência sensorial do usuário.

---

Desenvolvido por **Gabriel Maia** como solução ao desafio técnico.
