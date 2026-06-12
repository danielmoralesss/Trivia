# 🎓 Aula Trivia (Flutter)

Aplicación móvil desarrollada en **Flutter** para jugar trivia por categorías con interfaz sobria, temporizador por pregunta y retroalimentación visual instantánea.

<br>
<div align="center">
<table>
<tr>
<td align="center">
<b>Unison Logo</b><br><br>
<img src="assets/images/logo_unison.png" width="120" alt="Unison Logo"/>
</td>
<td align="center">
<b>Aula Trivia Icon</b><br><br>
<img src="assets/icons/app_icon.png" width="120" alt="Aula Trivia Icon"/>
</td>
</tr>
</table>
</div>

<br><br>

---

## 👨‍💻 Autores

- Daniel Morales
- Dilan Bañuelos

---

## 📌 Descripción del proyecto

**Aula Trivia** es una aplicación interactiva de preguntas y respuestas que permite a los usuarios:

- Seleccionar entre 4 categorías de conocimiento: **Ciencia**, **Geografía**, **Películas** y **Videojuegos**.
- Elegir un **modo de juego** (partida clásica o modo mixto con preguntas variadas).
- Responder preguntas con **temporizador** y validación visual instantánea.
- Obtener retroalimentación en tiempo real (respuesta correcta/incorrecta).
- Ver indicadores de **progreso**, **puntuación** y **tiempo restante**.
- Acceder a una pantalla de **resultados finales** con puntaje total, porcentaje de efectividad y recomendación de estudio.
- Reiniciar la partida o volver al inicio desde cualquier momento.

---

## 🛠 Tecnologías utilizadas

### 📱 Desarrollo

- Flutter SDK (versión 3.x+)
- Dart (3.x)
- Material Design 3
- Arquitectura modular por carpetas

### 🎮 Principales características

- Interfaz responsiva y adaptada a múltiples tamaños de pantalla.
- Assets personalizados (iconos, fuentes y logos).
- Temporizador con actualización en tiempo real.
- Gestión de estado modular.

---

## 🧩 Estructura del proyecto (`lib/`)

```bash
lib/
├── main.dart                            # Punto de entrada, inicialización de Firebase
├── app.dart                             # MaterialApp con tema y configuración
├── core/
│   ├── constants/
│   │   └── app_constants.dart          # Constantes de la aplicación
│   ├── theme/
│   │   ├── app_theme.dart              # ThemeData, tipografías, constantes visuales
│   │   └── app_colors.dart             # Paleta de colores (primario, secundario, errores)
│   └── utils/
│       └── validators.dart             # Funciones de validación y utilidades
├── data/
│   ├── models/
│   │   ├── question.dart               # Modelo de pregunta
│   │   ├── quiz_result.dart            # Modelo de resultado de trivia
│   │   └── category.dart               # Modelo de categoría
│   ├── question_bank/
│   │   ├── ciencia_questions.dart      # Banco de preguntas de Ciencia
│   │   ├── geografia_questions.dart    # Banco de preguntas de Geografía
│   │   ├── peliculas_questions.dart    # Banco de preguntas de Películas
│   │   └── videojuegos_questions.dart  # Banco de preguntas de Videojuegos
│   └── repositories/
│       └── quiz_repository.dart        # Acceso a datos y lógica de trivia
├── features/
│   ├── splash/
│   │   └── splash_screen.dart          # Pantalla de inicio con logo
│   ├── home/
│   │   ├── home_screen.dart            # Pantalla principal
│   │   └── home_controller.dart        # Lógica de navegación del home
│   ├── setup/
│   │   ├── category_selection_screen.dart   # Selector de categoría
│   │   └── game_mode_selection_screen.dart  # Selector de modo de juego
│   ├── quiz/
│   │   ├── quiz_screen.dart            # Pantalla principal de trivia
│   │   ├── quiz_controller.dart        # Lógica de la partida
│   │   └── quiz_timer.dart             # Widget de temporizador
│   ├── results/
│   │   ├── results_screen.dart         # Pantalla de resultados finales
│   │   └── results_controller.dart     # Lógica de resultados
│   └── leaderboard/
│       └── leaderboard_screen.dart     # Tabla de puntuaciones
└── shared/
    └── widgets/
        ├── app_background.dart         # Fondo personalizado
        ├── category_card.dart          # Tarjeta de categoría
        ├── question_card.dart          # Tarjeta de pregunta
        ├── answer_button.dart          # Botón de respuesta
        └── custom_button.dart          # Botón personalizado
```

---

## 🔍 Detalle de clases clave

### `data/models/question.dart`

- `Question` con propiedades:
  - `id`: Identificador único
  - `question`: Texto de la pregunta
  - `options`: Lista de opciones de respuesta
  - `correctAnswer`: Índice de la respuesta correcta
  - `category`: Categoría de la pregunta
  - `difficulty`: Nivel de dificultad

### `data/models/quiz_result.dart`

- `QuizResult` que contiene:
  - `totalQuestions`: Total de preguntas respondidas
  - `correctAnswers`: Número de respuestas correctas
  - `timeTaken`: Tiempo total consumido
  - `category`: Categoría jugada
  - `percentage`: Porcentaje de efectividad
- Método `getRecommendation()`: Devuelve recomendación de estudio basada en porcentaje.

### `data/models/category.dart`

- `enum Category { science, geography, movies, videogames }`
- Propiedades calculadas:
  - `title`, `description`, `icon`, `color`
  - Getters para nombres en español e inglés

### `data/repositories/quiz_repository.dart`

- Métodos principales:
  - `getQuestionsByCategory(Category category)`: Retorna preguntas de una categoría
  - `getRandomQuestions(int count)`: Retorna preguntas aleatorias
  - `getMixedQuestions(int count)`: Retorna mix de todas las categorías
  - `validateAnswer(Question question, int selectedIndex)`: Valida respuesta
  - `calculateScore()`: Calcula puntaje con fórmula

### `features/quiz/quiz_screen.dart`

- Vista principal de trivia con `StatefulWidget`.
- Renderización de pregunta y opciones con validación visual.
- Temporizador que cuenta regresivamente (`QuizTimer`).
- Indicadores de progreso (X de Y preguntas).
- Detección de respuesta correcta/incorrecta con animación.
- Navegación automática a siguiente pregunta o pantalla de resultados.

### `features/setup/category_selection_screen.dart`

- Selector visual de categorías con `GridView`.
- Tarjetas de categoría (`CategoryCard`) con ícono y descripción.
- Botón continuar que navega a `GameModeSelectionScreen`.

### `features/results/results_screen.dart`

- Pantalla final con:
  - Puntaje total y porcentaje de efectividad
  - Recomendación personalizada de estudio
  - Desglose de respuestas (correctas vs incorrectas)
  - Tiempo total consumido
  - Botones para reiniciar o volver al inicio

---

## 🎮 Flujo de experiencia de usuario

1. El usuario inicia en `SplashScreen` que muestra el logo de la app.
2. Navega a `HomeScreen` con opciones principales.
3. Selecciona una categoría en `CategorySelectionScreen`.
4. Elige modo de juego (clásico o mixto) en `GameModeSelectionScreen`.
5. Comienza la trivia en `QuizScreen` con temporizador y validación visual.
6. Responde preguntas; cada respuesta se valida inmediatamente con animación y retroalimentación.
7. Al finalizar todas las preguntas, se muestra `ResultsScreen` con puntaje, porcentaje y recomendación.
8. Puede reiniciar, seleccionar otra categoría o volver al inicio.

---

## 🖼 Imágenes de la aplicación

### Icono de la app

<div align="center">
<img src="assets/icons/app_icon.png" width="140" alt="Icono app" />
</div>

### Pantalla de Splash

<div align="center">
<table>
<tr>
<td align="center">
<b>Pantalla de Carga</b><br><br>
<img src="assets/images/carga.jpeg" width="220" alt="Splash Screen"/>
</td>
<td align="center">
<b>Pantalla Principal</b><br><br>
<img src="assets/images/Inicio.jpeg" width="220" alt="Home Screen"/>
</td>
</tr>
</table>
</div>

### Selección de Categoría y Modo de Juego

<div align="center">
<table>
<tr>
<td align="center">
<b>Selección de Categoría</b><br><br>
<img src="assets/images/cat.jpeg" width="220" alt="Category Selection"/>
</td>
<td align="center">
<b>Selección de Modo</b><br><br>
<img src="assets/images/mods.jpeg" width="220" alt="Mode Selection"/>
</td>
</tr>
</table>
</div>

### Pantalla de Trivia

<div align="center">
<table>
<tr>
<td align="center">
<b>Pregunta en Trivia</b><br><br>
<img src="assets/images/quest.jpeg" width="220" alt="Quiz Question"/>
</td>
<td align="center">
<b>Respuesta Correcta</b><br><br>
<img src="assets/images/correct.jpeg" width="220" alt="Correct Answer"/>
</td>
<td align="center">
<b>Respuesta Incorrecta</b><br><br>
<img src="assets/images/fall.jpeg" width="220" alt="Correct Answer"/>
</td>
</tr>
</table>
</div>

### Pantalla de Resultados y de Tiempo Agotado

<div align="center">
<table>
<tr>
<td align="center">
<b>Resultados Finales</b><br><br>
<img src="assets/images/result.jpeg" width="220" alt="Results Screen"/>
</td>
<td align="center">
<b>Tiempo Agotado</b><br><br>
<img src="assets/images/tiempo.jpeg" width="220" alt="Correct Answer"/>
</td>
</tr>
</table>
</div>

---

## 📋 Instalación y ejecución

### Prerrequisitos

- Flutter SDK 3.x instalado
- Dart SDK 3.x
- Android Studio o Xcode (según la plataforma destino)
- Conexión a internet

### Pasos de instalación

1. Clona el repositorio:

```bash
git clone <repository_url>
cd aula_trivia
```

2. Instala las dependencias:

```bash
flutter pub get
```

3. Ejecuta la aplicación:

```bash
flutter clean
flutter pub get
flutter run
```

Para generar APK:

```bash
flutter build apk --release
```
