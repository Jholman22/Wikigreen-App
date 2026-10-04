# 🌿 WikiGreen

**Enciclopedia móvil de plantas medicinales de América Latina.**
Consulta qué planta sirve para qué, cómo se prepara y qué precauciones tiene, todo sin conexión a internet.

![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.11-0175C2?logo=dart&logoColor=white)
![SQLite](https://img.shields.io/badge/SQLite-sqflite-003B57?logo=sqlite&logoColor=white)
![Platform](https://img.shields.io/badge/Plataforma-Android%20%7C%20iOS-3DDC84)

> ⚠️ **Aviso importante:** WikiGreen tiene fines **informativos y educativos**. No sustituye el diagnóstico, consejo o tratamiento de un profesional de la salud. Consulta a tu médico antes de usar cualquier planta medicinal, especialmente si estás embarazada, en lactancia, o tomas medicamentos.

---

## 📸 Capturas

> _Agrega aquí 3 o 4 capturas de la app (splash, inicio, detalle de planta, búsqueda)._
> Guárdalas en `docs/screenshots/` y enlázalas así:
>
> ![Inicio](docs/screenshots/inicio.png)
> ![Splash](docs/screenshots/splash.png)

---

## ✨ Funcionalidades

- **Splash animado** que inicializa la base de datos mientras carga.
- **Inicio (dashboard)** con estadísticas, planta destacada y acceso por categorías.
- **Catálogo de plantas** con filtro por categoría (Digestiva, Cicatrizante, Inmunológica, etc.).
- **Búsqueda** por nombre, nombre científico, región, categoría, usos y propiedades.
- **Ficha de detalle** con descripción, usos, propiedades, forma de preparación y precauciones.
- **Funciona 100 % offline:** los datos viven en una base de datos SQLite local.
- **Tema oscuro** con identidad visual propia.

### 🚧 En desarrollo

- Guardado real de favoritos (la pantalla existe, falta persistir los datos).

---

## 🛠️ Tecnologías

| Área | Herramienta |
|---|---|
| Framework | Flutter (Dart `^3.11.5`) |
| Base de datos local | [`sqflite`](https://pub.dev/packages/sqflite) |
| Rutas de archivos | [`path`](https://pub.dev/packages/path) |
| Íconos de la app | [`flutter_launcher_icons`](https://pub.dev/packages/flutter_launcher_icons) |
| Linting | [`flutter_lints`](https://pub.dev/packages/flutter_lints) |

---

## 🏗️ Arquitectura

El proyecto separa los datos de la interfaz en capas:

```
lib/
├── main.dart                  # Tema, navegación y pantallas de la UI
├── models/
│   └── plant_model.dart       # Clase Plant (toMap / fromMap)
├── database/
│   └── database_helper.dart   # SQLite: creación de tablas, CRUD y búsqueda
├── repositories/
│   └── plant_repository.dart  # Capa intermedia entre la UI y la base de datos
└── data/
    └── seed_data.dart         # Plantas iniciales que se cargan al crear la BD
```

**Flujo de datos:** `UI (main.dart)` → `PlantRepository` → `DatabaseHelper` → `SQLite`

La base de datos (`wikigreen.db`) se crea la primera vez que se abre la app y se llena con las plantas de `seed_data.dart`.

---

## 🚀 Cómo ejecutar el proyecto

### Requisitos

- [Flutter SDK](https://docs.flutter.dev/get-started/install) compatible con Dart `^3.11.5`
- Android Studio o VS Code con los plugins de Flutter y Dart
- Un emulador o un dispositivo físico (Android o iOS)

### Pasos

```bash
# 1. Clona el repositorio
git clone https://github.com/<tu-usuario>/wikigreen.git
cd wikigreen

# 2. Instala las dependencias
flutter pub get

# 3. Ejecuta la app
flutter run
```

### Generar el APK

```bash
flutter build apk --release
```

El archivo queda en `build/app/outputs/flutter-apk/app-release.apk`.

> **Nota:** `sqflite` funciona en Android e iOS. Para web o escritorio se necesita `sqflite_common_ffi`.

---

## 🌱 Cómo agregar una planta

Abre `lib/data/seed_data.dart` y añade un nuevo `Plant` a la lista `seedPlants`:

```dart
Plant(
  name: 'Nombre común',
  scientificName: 'Nombre científico',
  region: 'Región de uso',
  category: 'Categoría',
  description: 'Descripción de la planta.',
  uses: 'Uso 1|Uso 2|Uso 3',            // separados por |
  properties: 'Propiedad 1|Propiedad 2', // separados por |
  imageEmoji: '🌿',
  accentColorValue: const Color(0xFF4CAF50).value,
  preparation: 'Cómo se prepara.',
  caution: 'Precauciones y contraindicaciones.',
),
```

> Los datos iniciales solo se insertan cuando la base de datos se **crea por primera vez**. Si ya instalaste la app, desinstálala o borra sus datos para ver las plantas nuevas.

---

## 🗺️ Roadmap

- [ ] Persistir favoritos en SQLite
- [ ] Ampliar el catálogo de plantas
- [ ] Imágenes reales de las plantas
- [ ] Referencias y fuentes científicas en cada ficha
- [ ] Búsqueda que ignore tildes (`arnica` → `Árnica`)
- [ ] Modo claro
- [ ] Pruebas unitarias del repositorio y la base de datos
- [ ] Soporte multi-idioma

---

## 📚 Fuentes y consideraciones

La información de las plantas proviene de saberes de la medicina tradicional latinoamericana. Se recomienda contrastarla con fuentes científicas y profesionales de la salud antes de cualquier uso terapéutico.

---

## 👤 Autor

Proyecto desarrollado por **<tu nombre>**.
📧 <tu correo> · 🔗 <tu GitHub o LinkedIn>

---

## 📄 Licencia

Define aquí la licencia del proyecto (por ejemplo, [MIT](https://choosealicense.com/licenses/mit/)).
