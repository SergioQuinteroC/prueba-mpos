# Flutter Shopping Cart - Prueba Tecnica

Aplicacion Flutter basada en **BLoC + Clean Architecture** que consume `https://fakestoreapi.com/` para mostrar un catalogo, administrar carrito con sincronizacion entre pantallas y persistencia local.

## Como ejecutar

1. Instala Flutter 3.x y valida entorno:
   - `flutter doctor`
2. Instala dependencias:
   - `flutter pub get`
3. Ejecuta la app:
   - `flutter run`
4. Ejecuta pruebas:
   - `flutter test`

## Arquitectura

Se usa separacion por feature y por capas:

- **presentation**: pantallas, widgets y BLoCs
- **domain**: entidades, contratos y casos de uso
- **data**: datasource remoto, modelos y repositorios concretos
- **core/shared**: tema, router, network client y widgets reutilizables

Estructura principal:

```text
lib/
  core/
  features/
    products/
    cart/
    checkout/
  shared/
  app.dart
  main.dart
```

## Decisiones clave

### Persistencia del carrito

- Se usa `HydratedBloc` en `CartBloc`.
- El estado del carrito se serializa con `toJson/fromJson`.
- El carrito se recupera automaticamente al reiniciar la app.

### Navegacion

- Se usa `go_router`.
- Hay un `ShellRoute` con `AppScaffold` compartido para mantener el **header global**.
- Rutas:
  - `/` catalogo
  - `/cart` carrito
  - `/checkout` checkout
  - `/checkout/confirmation` confirmacion de pago

### Contador global del carrito

- `CartBloc` se provee en la raiz (global).
- El contador del header usa `state.totalItems` (suma de cantidades, no solo lineas).
- Cualquier cambio en Home, Cart o Checkout se refleja inmediatamente en todas las vistas.

## API usada

Se usa principalmente:

- `GET https://fakestoreapi.com/products`

Campos utilizados del producto:

- `id`
- `title`
- `price`
- `description`
- `category`
- `image`

## Comportamiento tras el pago

- En Checkout se completa un formulario simple (simulado).
- Al confirmar:
  1. Se muestra estado de procesamiento (2 segundos simulados).
  2. Se genera `orderId`.
  3. Se limpia el carrito (`CartCleared`).
  4. Se navega a pantalla de confirmacion.
- Desde confirmacion se puede volver al catalogo.

## Pruebas incluidas

- **Unit tests**
  - `CartBloc`: add, update cantidad, remove, serializacion
  - `ProductBloc`: exito y error al cargar catalogo
  - `ProductRepositoryImpl`: mapeo y manejo de errores
- **Widget tests**
  - `ProductCard`
  - `CartItemTile`
