# Courta

Courta is a clean, responsive Flutter application for mastering court terms, building legal awareness, and practicing with interactive learning activities across mobile, tablet, and desktop platforms.

## Tech Stack

- **Flutter** `3.44.3` (stable)
- **Dart** `3.12.2`
- **Design System**: Material 3 with centralized light and dark themes

## Folder Structure

```text
courta/
├── lib/
│   ├── main.dart                         # Entry point
│   ├── app.dart                          # Root MaterialApp, routes, and theme mode
│   ├── core/
│   │   ├── constants/
│   │   │   └── app_constants.dart        # App metadata, breakpoints, spacing, radii
│   │   ├── routes/
│   │   │   └── app_routes.dart           # Named routes & smooth transitions
│   │   ├── theme/
│   │   │   ├── app_colors.dart           # Brand & semantic color tokens
│   │   │   ├── app_text_styles.dart      # Material 3 typography scale
│   │   │   └── app_theme.dart            # Light & dark ThemeData
│   │   └── utils/
│   │       └── responsive.dart           # Breakpoint helpers & ResponsiveLayout
│   ├── data/
│   │   ├── models/                       # Shared data models
│   │   └── services/                     # API & storage services
│   ├── features/
│   │   ├── splash/
│   │   │   └── presentation/
│   │   │       └── screens/
│   │   │           └── splash_screen.dart        # Animated splash screen
│   │   ├── onboarding/
│   │   │   ├── data/
│   │   │   │   └── onboarding_page_data.dart     # Slide content definitions
│   │   │   └── presentation/
│   │   │       └── screens/
│   │   │           └── onboarding_screen.dart    # 3-page onboarding flow
│   │   ├── home/
│   │   │   ├── data/
│   │   │   │   └── home_data.dart                # Shortcuts & search index
│   │   │   └── presentation/
│   │   │       └── screens/
│   │   │           └── home_screen.dart          # Welcome, search, categories, shortcuts
│   │   └── learning/
│   │       ├── data/
│   │       │   └── learning_sections.dart        # Module & topic definitions
│   │       └── presentation/
│   │           └── screens/
│   │               └── learning_section_screen.dart # Shared destination screen & preview sheet
│   └── shared/
│       └── widgets/
│           ├── brand_logo.dart                   # Courta mark & wordmark
│           └── responsive_container.dart         # Max-width centered wrapper
└── test/
    └── widget_test.dart                  # Splash, onboarding, home, search & route tests
```

## Navigation Flow

| Route | Screen | Description |
| --- | --- | --- |
| `/` | `SplashScreen` | Animated brand logo, name, tagline, progress bar, and pulsing dots loader |
| `/onboarding` | `OnboardingScreen` | 3-page walkthrough (Court Terms, Legal Awareness, Learning Activities) with working **Next**, **Back**, **Skip**, and **Get Started** actions |
| `/home` | `HomeScreen` | Welcome header, live search bar, category cards, learning shortcuts, and adaptive tabs (Home, Glossary, Quizzes, Saved) |
| `/glossary` | `LearningSectionScreen` | Court terms glossary with optional search query highlighting |
| `/awareness` | `LearningSectionScreen` | Legal awareness guides and citizen rights summaries |
| `/quizzes` | `LearningSectionScreen` | Practice quizzes and challenge previews |
| `/scenarios` | `LearningSectionScreen` | Step-by-step real-world case scenarios |
| `/saved` | `LearningSectionScreen` | Bookmarked court terms and guides |

## Features Added

- **Prompt 1**: Project scaffolding (`courta`), clean modular architecture, Material 3 light/dark theme, responsive layout shell, and setup documentation.
- **Prompt 2**: Animated splash screen featuring the Courta logo with glow pulse, brand wordmark, tagline, linear progress bar + staggered dot loader, and fade-transition replacement navigation.
- **Prompt 3**: Three-page responsive onboarding flow explaining **Master Court Terms**, **Build Legal Awareness**, and **Learning Activities** with animated page indicators and working **Next**, **Previous**, **Skip**, and **Get Started** buttons.
- **Prompt 4**: Redesigned Home screen with welcome banner, live-filtering search bar, responsive **Categories** grid, **Learning Shortcuts**, quick-tour replay, and connected navigation for every button and tab to its dedicated screen.

## Responsive Breakpoints

| Category | Width | Navigation | Category Columns |
| --- | --- | --- | --- |
| Mobile | `< 600px` | Bottom `NavigationBar` | 2 (1 on `< 340px`) |
| Tablet | `600px – 1023px` | Compact `NavigationRail` | 2 |
| Desktop | `>= 1024px` | Extended `NavigationRail` | 4 |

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
