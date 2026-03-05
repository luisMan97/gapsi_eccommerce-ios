# gapsi_ecommerce-ios

App iOS en SwiftUI para buscar productos en Walmart y guardar historial local de busquedas.

## Objetivo

- Buscar productos por keyword.
- Mostrar resultados paginados.
- Guardar historial local y usarlo como sugerencias.

## Stack Tecnico

- SwiftUI (`@Observable`, `NavigationStack`, `searchable`).
- SwiftData (`ModelContainer`, `ModelContext`, `@Query`) para historial local.
- Clean Architecture + MVVM.
- Inyeccion por protocolos + Factory.
- Unit tests con `Testing` (Swift Testing).

## Arquitectura (resumen)

El proyecto usa estructura feature-first y separacion por capas:

- `Core`: infraestructura compartida (networking).
- `Features/<Feature>`: cada feature es autocontenida.
- `Data` (dentro de la feature): DTOs, mappers, data sources, repository.
- `Domain` (dentro de la feature): entities, protocolos de repository, use cases.
- `Presentation` (dentro de la feature): ViewModel + vistas SwiftUI.
- `DI` (dentro de la feature): Factory (composition root de la feature).

Dependencias:

- `Presentation` depende de `Domain`.
- `Domain` depende de protocolos, no de implementaciones concretas.
- `Data` implementa contratos de `Domain`.
- `DI/Factory` conecta todo.

## Decisiones Tecnicas Clave

1. **Una sola feature activa (`ProductSearch`)**

- Incluye busqueda de productos y search history en la misma feature, porque ambas pantallas pertenecen al mismo flujo.

2. **Repository unico por feature**

- `ProductSearchRepository` concentra operaciones de busqueda remota y escritura local (`save`, `delete`).

3. **DataSources por origen**

- `ProductSearchRemoteDataSource` para API.
- `SearchHistoryLocalDataSource` para SwiftData.
- El repository orquesta ambos.

4. **Factory como composition root**

- `ProductSearchFactory` expone un solo entrypoint publico (`getProductSearchView(...)`).
- La vista se retorna ya cableada con repository, use cases y view model.

5. **Responsabilidad de vistas**

- `ProductSearchView` contiene el `ProductSearchViewModel`.
- `SearchHistoryView` es una vista "dumb": renderiza y expone callbacks (`onSelect`, `onDelete`), sin logica de negocio propia.

6. **Estado de UI explicito**

- `ProductSearchViewModel` usa `ProductSearchViewState` (`idle`, `loading`, `loaded`, `failed`) para evitar combinaciones ambiguas de flags.

7. **Errores y concurrencia**

- Boundary de red con `NetworkError` tipado.
- Operaciones remotas con `async/await`.
- Tests con reglas de aislamiento (`@MainActor` en suites/metodos que lo requieren).

## Estructura Actual

```text
gapsi_ecommerce-ios/
├── Core/
│   └── Networking/
├── Features/
│   └── ProductSearch/
│       ├── DI/
│       ├── Data/
│       │   ├── DTOs/
│       │   ├── DataSources/
│       │   ├── Mappers/
│       │   ├── Models/
│       │   └── Repositories/
│       ├── Domain/
│       │   ├── Entities/
│       │   ├── Repositories/
│       │   └── UseCases/
│       └── Presentation/
├── Main/
└── Resources/
```

## Ejecutar

Abrir en Xcode:

```bash
open gapsi_ecommerce-ios.xcodeproj
```

Build por linea de comandos:

```bash
xcodebuild -scheme gapsi_ecommerce-ios -destination 'generic/platform=iOS Simulator' build
```

Tests unitarios:

```bash
xcodebuild -scheme gapsi_ecommerce-ios -destination 'platform=iOS Simulator,name=iPhone 17' -only-testing:gapsi_ecommerce-iosTests test
```
