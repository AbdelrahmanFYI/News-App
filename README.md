# News Android App

## Clean Architecture Implementation

### 1. Domain Layer (Business Logic)
- Contains enterprise-wide business rules
- Defines `Article` entity and repository contracts
- Includes use cases like `GetTopHeadlines` and `SearchArticles`
- Completely framework-independent

### 2. Data Layer (Implementation Details)
- Implements domain interfaces
- Handles API communication via `NewsRemoteDataSource`
- Converts DTOs (`ArticleModel`) to domain entities
- Implements `NewsRepository` contract

### 3. Presentation Layer (UI)
- Contains Flutter-specific code
- Uses BLoC for state management
- Divides UI into pages and reusable widgets
- Depends only on domain layer

## SOLID Principles Applied

### 1. Single Responsibility Principle
- Each class has one responsibility:
    - `NewsRemoteDataSource` - handles API communication
    - `NewsRepository` - mediates between data sources and domain
    - Use cases - each implements one business rule

### 2. Open/Closed Principle
- Entities are open for extension but closed for modification
- New data sources can be added without changing repositories
- New features can be added via new use cases

### 3. Liskov Substitution Principle
- Repository implementations properly substitute their interfaces
- All use cases implement the same `UseCase` interface

### 4. Interface Segregation Principle
- Small, focused interfaces (`NewsRepository`, `NewsRemoteDataSource`)
- Clients depend only on methods they need

### 5. Dependency Inversion Principle
- High-level modules depend on abstractions
- Dependency injection through `GetIt`
- BLoC depends on use case interfaces, not implementations

## Commit History Structure

1. **Initial Setup**
    - Add project structure scaffolding
    - Configure basic dependencies

2. **Domain Layer Implementation**
    - Add Article entity
    - Create NewsRepository interface
    - Implement GetTopHeadlines use case
    - Add SearchArticles use case

3. **Data Layer Implementation**
    - Add NewsRemoteDataSource
    - Implement ArticleModel
    - Create NewsRepositoryImpl
    - Add error handling

4. **Presentation Layer Implementation**
    - Setup BLoC state management
    - Implement HomePage
    - Create ArticleDetailPage
    - Add search functionality

5. **Dependency Injection**
    - Configure GetIt
    - Register all dependencies
    - Initialize DI in main.dart

6. **Final Polish**
    - Add error handling UI
    - Implement pull-to-refresh
    - Add loading states
    - Final UI tweaks