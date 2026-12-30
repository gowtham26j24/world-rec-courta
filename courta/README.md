# Courta

Courta is a clean, responsive Flutter application structured for incremental feature growth across mobile, tablet, and desktop platforms.

## Tech Stack

- **Flutter** `3.44.3` (stable)
- **Dart** `3.12.2`
- **Design System**: Material 3 with centralized light and dark themes

## Folder Structure

```text
courta/
├── lib/
│   ├── main.dart                     # Entry point
│   ├── app.dart                      # Root MaterialApp, routes, and theme mode
│   ├── core/
│   │   ├── constants/
│   │   │   └── app_constants.dart    # App metadata, breakpoints, spacing, radii
│   │   ├── routes/
│   │   │   └── app_routes.dart       # Named route definitions
│   │   ├── theme/
│   │   │   ├── app_colors.dart       # Brand & semantic color tokens
│   │   │   ├── app_text_styles.dart  # Material 3 typography scale
│   │   │   └── app_theme.dart        # Light & dark ThemeData
│   │   └── utils/
│   │       └── responsive.dart       # Breakpoint helpers & ResponsiveLayout
│   ├── data/
│   │   ├── models/                   # Data models
│   │   └── services/                 # API & storage services
│   ├── features/
│   │   └── home/
│   │       └── presentation/
│   │           └── screens/
│   │               └── home_screen.dart  # Adaptive navigation shell
│   └── shared/
│       └── widgets/
│           ├── brand_logo.dart           # Courta mark & wordmark
│           └── responsive_container.dart # Max-width centered layout wrapper
└── test/
    └── widget_test.dart              # Responsive layout & theme toggle tests
```

## Responsive Breakpoints

| Category | Width | Navigation | Grid Columns |
| --- | --- | --- | --- |
| Mobile | `< 600px` | Bottom `NavigationBar` | 1 |
| Tablet | `600px – 1023px` | Compact `NavigationRail` | 2 |
| Desktop | `>= 1024px` | Extended `NavigationRail` | 3 |

## Prerequisites

- Flutter SDK `3.44+` installed and added to `PATH`
- Android Studio / Xcode / Chrome / Windows desktop toolchain depending on your target platform

Verify your setup:

```bash
flutter doctor
```

## Getting Started

1. Navigate into the app directory:

   ```bash
   cd courta
   ```

2. Install dependencies:

   ```bash
   flutter pub get
   ```

3. Run the app:

   ```bash
   # Default connected device or emulator
   flutter run

   # Web (Chrome)
   flutter run -d chrome

   # Windows desktop
   flutter run -d windows
   ```

## Quality Checks

Run static analysis and widget tests:

```bash
flutter analyze
flutter test
```
