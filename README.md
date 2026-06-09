# Aula Trivia - Tarea 06

Aplicación móvil desarrollada en **Flutter** para jugar trivia por categorías. Esta versión usa una interfaz más sobria y genérica, con una paleta oscura neutral, acentos moderados y componentes de lectura clara.

<img src="assets/icons/app_icon.png" width="120" alt="App Icon"/>

---

## Autores

- Daniel Morales
- Dilan Bañuelos

---

## Descripción

**Aula Trivia** permite seleccionar una categoría, elegir un modo de juego y responder preguntas con temporizador. La aplicación muestra retroalimentación visual al responder, actualiza el progreso de la partida y presenta una pantalla final con puntaje, porcentaje de efectividad y recomendación de estudio.

Categorías disponibles:

- Ciencia
- Geografía
- Películas
- Videojuegos

La opción de **Cultura general** fue retirada del selector de categorías y del modo mixto para cumplir con el rediseño solicitado.

---

## Funcionalidades principales

- Pantalla de inicio con identidad institucional de la Universidad de Sonora.
- Selección de categoría y modo de juego.
- Trivia con preguntas aleatorias.
- Temporizador por pregunta.
- Validación visual de respuestas correctas e incorrectas.
- Indicadores de progreso, puntuación y tiempo restante.
- Resultados finales con resumen y recomendación.
- Botón para reiniciar la partida o volver al inicio.

---

## Tecnologías utilizadas

- Flutter SDK 3.x
- Dart 3.x
- Material Design 3
- Arquitectura modular por carpetas
- Assets personalizados
- `flutter_launcher_icons` para icono personalizado

---

## Estructura principal del proyecto

```bash
lib/
├── main.dart
├── app.dart
├── core/
│   ├── constants/
│   ├── theme/
│   └── utils/
├── data/
│   ├── models/
│   ├── question_bank/
│   │   ├── ciencia_questions.dart
│   │   ├── geografia_questions.dart
│   │   ├── peliculas_questions.dart
│   │   └── videojuegos_questions.dart
│   └── repositories/
├── features/
│   ├── home/
│   ├── setup/
│   ├── quiz/
│   ├── results/
│   └── splash/
└── shared/
    └── widgets/
```

---

## Diseño visual

El rediseño elimina el estilo neón anterior y usa una propuesta visual más genérica:

- Fondo oscuro sobrio.
- Tarjetas con bordes suaves.
- Acentos dorados y grises.
- Menos saturación de color.
- Botones y tarjetas sin efectos llamativos excesivos.
- Mayor prioridad a legibilidad y claridad.

---

## Ejecución

```bash
flutter clean
flutter pub get
flutter run
```

Para generar APK:

```bash
flutter build apk --release
```

---

## Entregables esperados

- Código fuente completo.
- README organizado.
- Icono personalizado.
- Release 1.0 con APK.
- Evidencias visuales de la aplicación.
