# Flutter Boilerplate

A production-ready Flutter starter template with a centralized design system, localization, and best-practice project structure. **Start any new Flutter project from here — skip all the repetitive setup.**

## What's Inside

| Category | What's Done |
|----------|-------------|
| **Dependencies** | riverpod, go_router, intl, form_validator |
| **Theme System** | Centralized colors, typography, spacing, radius, shadows, durations |
| **Dark Mode** | Full light & dark theme out of the box |
| **Localization** | English i18n with 100+ strings, ready to add more languages |
| **Extensions** | `context.l10n`, `context.isDarkMode`, `context.isMobile`, string utils |
| **Web Support** | Chrome DevTools ready (`flutter run -d chrome`) |
| **Project Structure** | Clean, scalable folder layout for any app |
| **Common Widgets** | AppButton, AppCard, AppAppBar, LoadingWidget, EmptyStateWidget, AppErrorWidget |

## Quick Start

```bash
# 1. Copy this folder
cp -r flutter-boilerplate my-new-app

# 2. Update project name in pubspec.yaml

# 3. Get dependencies
flutter pub get

# 4. Run on Chrome
flutter run -d chrome
```

Then follow **docs/NEW_PROJECT_GUIDE.md** for step-by-step instructions.

## Design System

All design tokens are in `lib/core/theme/` — single source of truth.

```dart
// Import everything with one line
import 'package:yourapp/core/theme/theme.dart';

// Use anywhere
Container(
  color: AppColors.primaryLight,
  padding: EdgeInsets.all(AppSpacing.lg),
  child: Text('Hello', style: AppTextStyles.h3()),
)
```

**Change the brand color in ONE file → entire app updates.**

See **docs/THEME_SYSTEM_GUIDE.md** for full reference.

## Documentation

| File | Purpose |
|------|---------|
| `docs/BOILERPLATE_SETUP.md` | What's included and how it's set up |
| `docs/NEW_PROJECT_GUIDE.md` | How to start a new project from this boilerplate |
| `docs/THEME_SYSTEM_GUIDE.md` | Full theme system reference (colors, spacing, typography, etc.) |

## Folder Structure

```
lib/
├── app/
│   ├── localization/          Locale Riverpod provider
│   ├── router/                GoRouter setup (define routes here)
│   └── main.dart              App entry point (wire up theme + router)
├── core/
│   ├── theme/                 ← ALL DESIGN TOKENS (never touch elsewhere)
│   │   ├── colors.dart
│   │   ├── text_styles.dart
│   │   ├── spacing.dart
│   │   ├── radius.dart
│   │   ├── durations.dart
│   │   ├── shadows.dart
│   │   ├── app_theme.dart
│   │   └── theme.dart
│   ├── extensions/
│   │   ├── context_extensions.dart
│   │   └── string_extensions.dart
│   └── providers/             Global Riverpod providers (theme, locale, auth, etc.)
├── features/                  One folder per feature
│   └── [feature]/
│       ├── screens/
│       └── widgets/
└── shared/
    ├── models/                Domain models
    └── widgets/               Reusable UI components
```

## Versions

| Package | Version |
|---------|---------|
| Flutter | 3.41.9 |
| Dart | 3.11.5 |
| riverpod | 2.4.0 |
| go_router | 12.0.0 |
| intl | 0.20.2 |
| form_validator | 2.1.0 |
