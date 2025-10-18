# Verificador de Palíndromos

Una aplicación de Flutter para verificar si una palabra o frase es un palíndromo.

## Arquitectura

El proyecto sigue una arquitectura limpia básica con las siguientes capas:

- **`data`**: (No implementada en este ejemplo) Repositorios, fuentes de datos.
- **`domain`**: Contiene la lógica de negocio principal.
  - **`use_cases`**: Casos de uso específicos de la aplicación.
- **`presentation`**: Contiene la UI y la lógica de presentación.
  - **`screens`**: Las pantallas principales de la aplicación.
  - **`widgets`**: Widgets reutilizables.
  - **`providers`**: Manejadores de estado (usando Provider).

## Cómo ejecutar la aplicación

1.  Asegúrate de tener Flutter instalado.
2.  Clona el repositorio o descarga el código fuente.
3.  Abre el proyecto en tu editor de código preferido.
4.  Ejecuta el siguiente comando en la terminal para obtener las dependencias:

    ```bash
    flutter pub get
    ```

5.  Ejecuta la aplicación con el siguiente comando:

    ```bash
    flutter run
    ```

## Cómo ejecutar las pruebas

Para ejecutar las pruebas unitarias, usa el siguiente comando:

```bash
flutter test
```