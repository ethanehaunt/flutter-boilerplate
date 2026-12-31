# Flutter Boilerplate - Setup Documentation

## What's Included

This is a **generic, reusable Flutter boilerplate** for building production-ready apps. It includes all foundational setup and design system patterns.

### ✅ Completed Setup (Generic)

#### Phase 1.1: Project Initialization
- Flutter project structure
- pubspec.yaml configured
- .gitignore for Flutter
- README.md

#### Phase 1.2: Core Dependencies
```yaml
dependencies:
  riverpod: ^2.4.0
  flutter_riverpod: ^2.4.0
  go_router: ^12.0.0
  intl: ^0.20.2
  form_validator: ^2.1.0
```
- State management ready (Riverpod)
- Navigation ready (GoRouter)
- Localization ready (i18n)
- Form validation ready

#### Phase 1.3: Chrome Setup
- Web support enabled: `flutter config --enable-web`
- Run on Chrome: `flutter run -d chrome`
- DevTools debugging ready

#### Phase 1.4: Localization (i18n)
- **English translations**: `lib/l10n/app_en.arb` (100+ strings)
- Auto-generated `AppLocalizations` class
- Context helper: `context.l10n` for accessing translations
- Ready to add more languages (Hindi, etc.)

**Key Strings Included:**
- Navigation (home, exams, dashboard, profile, results)
- Buttons (create, start, submit, next, previous, login, logout, etc.)
- Form labels and hints
- Status badges (draft, published, closed, etc.)
- Messages (loading, success, error, etc.)
- Validation messages
- Error messages

#### Phase 1.5: Centralized Theme System (SINGLE SOURCE OF TRUTH)
```
lib/core/theme/
├── colors.dart           → All colors (80+ constants, light & dark modes)
├── text_styles.dart      → All typography (h1-h5, body, labels, button, etc.)
├── spacing.dart          → All spacing (xs, sm, md, lg, xl, xxl, xxxl, huge)
├── radius.dart           → All border radius (none, xs, sm, md, lg, xl, xxl, full)
├── durations.dart        → All animation durations (fast, normal, medium, slow, etc.)
├── shadows.dart          → All shadows/elevations (sm, md, lg, xl, xxl)
├── app_theme.dart        → Complete Material 3 themes (light & dark)
└── theme.dart            → Master export (single import)
```

**Why Centralized?**
- Change primary color once in `colors.dart` → ENTIRE APP UPDATES
- Change button height once in `spacing.dart` → ALL BUTTONS UPDATE
- Change header font size once in `text_styles.dart` → ALL HEADERS UPDATE
- **NO hardcoded colors, spacing, or fonts in individual files**

#### Phase 1.6 & 1.7: Project Structure + Reusable Widgets
```
lib/
├── app/
│   ├── localization/
│   │   └── localization_provider.dart   ✅ locale Riverpod provider
│   ├── router/
│   │   └── app_router.dart              ← define routes here (Step 6)
│   └── main.dart                        ✅ wired (Riverpod + GoRouter + theme + i18n)
├── core/
│   ├── theme/                           ✅ ALL design tokens (never touch elsewhere)
│   │   ├── colors.dart
│   │   ├── text_styles.dart
│   │   ├── spacing.dart
│   │   ├── radius.dart
│   │   ├── durations.dart
│   │   ├── shadows.dart
│   │   ├── app_theme.dart
│   │   └── theme.dart                   ← single import for all theme constants
│   ├── extensions/
│   │   ├── context_extensions.dart      ✅ context.l10n, context.isDarkMode, etc.
│   │   └── string_extensions.dart      ✅ isValidEmail(), capitalize(), etc.
│   ├── providers/
│   │   └── app_providers.dart           ✅ themeProvider; add domain providers (Step 5)
│   └── utils/
│       └── dummy_data.dart              ← implement per project (Step 4)
├── features/                            ← one folder per feature (Step 8)
│   └── [your_feature]/
│       ├── screens/
│       └── widgets/
├── shared/
│   ├── models/                          ← define per project (Step 4)
│   └── widgets/                         ✅ 6 generic reusable widgets
│       ├── app_button.dart
│       ├── app_card.dart
│       ├── app_app_bar.dart
│       ├── loading_widget.dart
│       ├── empty_state_widget.dart
│       └── error_widget.dart
└── l10n/
    └── app_en.arb                       ✅ 100+ English strings; update for your domain
```

#### Phase 1.7: Common Reusable Widgets

All widgets in `lib/shared/widgets/` — zero hardcoded values, all use theme constants.

| Widget | Description |
|--------|-------------|
| `AppButton` | 4 variants (primary/secondary/outlined/text), 3 sizes, loading spinner, leading/trailing icons, full-width mode |
| `AppCard` | Tappable card with border, elevation, custom padding/bg |
| `AppAppBar` | App bar with back button, actions, optional bottom widget |
| `LoadingWidget` | Centered spinner + optional message |
| `EmptyStateWidget` | Icon + title + description + optional action button |
| `AppErrorWidget` | Error icon + message + retry button |

> **Domain-specific status badges** (like Draft/Published/Closed) are NOT in the boilerplate — create them per project in `lib/shared/widgets/` using `AppColors` status constants that are already defined in `colors.dart`.

---

## Key Extensions & Helpers

### Context Extensions (`context_extensions.dart`)
```dart
// Access localized strings
Text(context.l10n.buttonLogin)

// Screen size helpers
if (context.isMobile) { ... }
if (context.isTablet) { ... }
if (context.isDesktop) { ... }

// Dark mode detection
if (context.isDarkMode) { ... }

// Quick color access
context.primaryColor
context.backgroundColor
context.errorColor
```

### String Extensions (`string_extensions.dart`)
```dart
// Validation
"user@example.com".isValidEmail()
"MyPassword123!".isStrongPassword()

// Formatting
"hello".capitalize()           // "Hello"
"HELLO WORLD".toSentenceCase() // "Hello world"
"Hello World".truncate(8)      // "Hello..."
```

### Localization Provider (`localization_provider.dart`)
```dart
final localeProvider = StateProvider<Locale>((ref) {
  return const Locale('en');
});
// Currently English only - ready to add more languages
```

---

## Using This Boilerplate for a New Project

See **NEW_PROJECT_GUIDE.md** for step-by-step instructions.

---

## Theme System Deep Dive

See **THEME_SYSTEM_GUIDE.md** for detailed theme documentation.

---

## File Organization Rules

1. **NO hardcoded colors** → Use `AppColors.primary`, `AppColors.getTextPrimary(isDark)`
2. **NO hardcoded spacing** → Use `AppSpacing.lg`, `AppSpacing.md`
3. **NO hardcoded font sizes** → Use `AppTextStyles.h1()`, `AppTextStyles.bodyMedium()`
4. **NO hardcoded radius** → Use `AppRadius.mdRadius`, `AppRadius.mdRadius`
5. **NO hardcoded animations** → Use `AppDurations.normal`, `AppDurations.pageTransition`
6. **NO hardcoded shadows** → Use `AppShadows.cardShadow`, `AppShadows.modalShadow`

---

## To Use This Boilerplate

1. Clone or copy this folder
2. Rename project: `flutter pub global run rename:main --all com.newcompany.newproject`
3. Follow **NEW_PROJECT_GUIDE.md**
4. Start building domain-specific models and screens

---

## What to Customize

- **Brand colors**: Edit `lib/core/theme/colors.dart`
- **Typography**: Edit `lib/core/theme/text_styles.dart`
- **Spacing/Sizing**: Edit `lib/core/theme/spacing.dart`
- **Localization strings**: Add to `lib/l10n/app_en.arb` (and new languages)
- **Common widgets**: Customize `lib/shared/widgets/` as needed

---

## Next Steps for New Projects

1. Copy this boilerplate
2. Replace domain models (in `lib/shared/models/`)
3. Create Riverpod providers (in `lib/core/providers/`)
4. Build feature screens (in `lib/features/`)
5. Update routing (in `lib/app/router/app_router.dart`)

See **NEW_PROJECT_GUIDE.md** for detailed walkthrough.
