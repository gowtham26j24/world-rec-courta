# Courta

Workspace for the **Courta** Flutter application (located in [`courta/`](courta/)).

## Tech Stack

- **Flutter** `3.44.3` (stable)
- **Dart** `3.12.2`
- **Design System**: Material 3 with responsive light & dark themes

## Progress

- **Prompt 1**: Created `courta` with clean folder structure, professional Material 3 light/dark theme, responsive layout shell, and setup docs.
- **Prompt 2**: Added an animated splash screen (`SplashScreen`) with the Courta logo, app name, tagline, progress bar + pulsing dots loader, and smooth replacement navigation.
- **Prompt 3**: Added a 3-page responsive onboarding flow (`OnboardingScreen`) covering **Court Terms**, **Legal Awareness**, and **Learning Activities** with working **Next**, **Back**, **Skip**, and **Get Started** buttons.
- **Prompt 4**: Designed the Home screen with welcome header, live search bar, category cards, learning shortcuts, and full navigation connecting every button and tab to its target screen.

## Quick Setup

```bash
cd courta
flutter pub get
flutter run
```

For full folder structure, navigation flow, responsive breakpoints, prerequisites, and platform commands, see [`courta/README.md`](courta/README.md).

## Verification

```bash
cd courta
flutter analyze
flutter test
```
