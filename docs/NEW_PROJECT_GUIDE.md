# Starting a New Project from This Boilerplate

## When You Hand This to Claude (or any developer):

> "I want to build **[PROJECT NAME]**. It's a **[brief description]**.
> Use the boilerplate at `/home/somend/Gupshup/Flutter Apps/flutter-boilerplate/`.
> Read all files inside its `/docs` folder before we start.
> Then follow `NEW_PROJECT_GUIDE.md` from Step 1."

---

## Prerequisites (Already Done in Boilerplate)

✅ Flutter project structure created  
✅ riverpod, go_router, intl, form_validator installed  
✅ Chrome web support enabled  
✅ English localization (i18n) ready  
✅ Centralized theme system (colors, spacing, typography, shadows, radius, durations)  
✅ Context extensions (`context.l10n`, `context.isMobile`, `context.isDarkMode`)  
✅ String extensions (validation, formatting)  
✅ 6 reusable widgets built (AppButton, AppCard, AppAppBar, LoadingWidget, EmptyStateWidget, AppErrorWidget)  

---

## Step 1: Clone & Rename the Boilerplate

```bash
# Copy the boilerplate
cp -r "/path/to/flutter-boilerplate" "/path/to/your-project-name"

# Update project name in pubspec.yaml
name: your_project_name
description: "Your project description"

# Update app name in android/app/src/main/AndroidManifest.xml
# Update app name in ios/Runner/Info.plist
```

---

## Step 2: Customize the Theme for Your Brand

Before building any screens, set your brand's colors. Edit `lib/core/theme/colors.dart`:

```dart
// Change primary colors (your brand color)
static const Color primaryLight = Color(0xFF2563EB);  // ← Your brand color
static const Color primaryDark = Color(0xFF3B82F6);   // ← Darker shade for dark mode

// Change secondary/accent colors if needed
static const Color secondaryLight = Color(0xFFF59E0B);
```

Done. Every button, AppBar, link, and focus ring in the whole app will use your brand color.

See **THEME_SYSTEM_GUIDE.md** for full reference on what to customize.

---

## Step 3: Update Localization Strings

Open `lib/l10n/app_en.arb` and:

1. Replace app-specific string keys with your project's strings
2. Keep generic ones (buttons, errors, messages) — they're reusable
3. Add new keys specific to your domain

Then regenerate:
```bash
flutter gen-l10n
```

---

## Step 4: Define Your Domain Models

Create models in `lib/shared/models/` based on your project's data:

```dart
// Example: For a Todo app
// lib/shared/models/todo_model.dart
class TodoModel {
  final String id;
  final String title;
  final bool isDone;
  final DateTime createdAt;

  TodoModel({...});

  factory TodoModel.dummy() => TodoModel(
    id: '1',
    title: 'Buy groceries',
    isDone: false,
    createdAt: DateTime.now(),
  );
}
```

**One dummy factory per model** — used for UI-first development before backend is ready.

Create a dummy data factory in `lib/core/utils/dummy_data.dart`:
```dart
class DummyData {
  static List<TodoModel> generateTodos() => [...];
  static UserModel generateUser() => ...;
}
```

---

## Step 5: Set Up Riverpod Providers

Create providers in `lib/core/providers/app_providers.dart`:

```dart
// Theme provider (already included in boilerplate)
final themeProvider = StateProvider<ThemeMode>((ref) => ThemeMode.light);

// Auth provider (dummy for UI-first)
final currentUserProvider = StateProvider<UserModel?>((ref) => DummyData.generateUser());

// Your domain providers
final todosProvider = StateProvider<List<TodoModel>>((ref) => DummyData.generateTodos());
```

---

## Step 6: Set Up Routing

Open `lib/app/router/app_router.dart` and define your routes:

```dart
final appRouter = GoRouter(
  initialLocation: '/splash',
  routes: [
    GoRoute(path: '/splash', builder: (ctx, state) => SplashScreen()),
    GoRoute(path: '/login', builder: (ctx, state) => LoginScreen()),
    GoRoute(path: '/home', builder: (ctx, state) => HomeScreen()),
    // ... your routes
  ],
);
```

---

## Step 7: Wire Up `main.dart` ✅ Already Done

`lib/main.dart` is fully wired — Riverpod + GoRouter + theme (light/dark) + i18n. The only thing to change is the app title:

```dart
// In lib/main.dart — change this one line:
title: 'My App', // ← replace with your app name
```

Everything else (ProviderScope, MaterialApp.router, theme, localization delegates) is ready to go.
```

---

## Step 8: Build Screens (UI First, Dummy Data)

For every feature, follow this order:

1. **Screen file** → Create the screen widget in `lib/features/your_feature/screens/`
2. **Use dummy data** → Pull from Riverpod providers with dummy data
3. **Use theme constants** → Always import `core/theme/theme.dart`
4. **Test on Chrome** → `flutter run -d chrome`
5. **No backend yet** → Only connect real backend after ALL UI is done

**Every screen rule:**
```dart
import 'package:yourapp/core/theme/theme.dart';

class HomeScreen extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = context.isDarkMode;
    // ✅ Use AppColors, AppSpacing, AppTextStyles
    // ❌ Never use Color(0xFF...), EdgeInsets.all(16), TextStyle(fontSize: 14)
  }
}
```

---

## Step 9: Connect Real Backend

Once ALL UI screens look good with dummy data:

1. Set up your backend (Supabase, Firebase, REST API, etc.)
2. Install backend package
3. Create service files in `lib/services/`
4. Create exception handling in `lib/core/exceptions/`
5. Update Riverpod providers to fetch from real services
6. Replace dummy data with real data — UI stays the same

---

## Step 10: Testing

1. Unit tests for models and services
2. Widget tests for key screens
3. Integration tests for complete flows
4. Test on Chrome, then mobile

---

## Project Structure Template

```
lib/
├── app/
│   ├── localization/
│   │   └── localization_provider.dart     ✅ Done
│   ├── router/
│   │   └── app_router.dart                ← Step 6
│   └── main.dart                          ✅ wired (change title only)
├── core/
│   ├── theme/                             ✅ Done (all 7 files)
│   ├── extensions/
│   │   ├── context_extensions.dart        ✅ Done
│   │   └── string_extensions.dart         ✅ Done
│   ├── providers/
│   │   └── app_providers.dart             ← Step 5
│   ├── exceptions/                        ← Step 9
│   └── utils/
│       └── dummy_data.dart                ← Step 4
├── features/
│   ├── auth/                              ← Step 8
│   │   ├── screens/
│   │   └── widgets/
│   └── [your_feature]/                    ← Step 8
│       ├── screens/
│       ├── widgets/
│       └── providers/
├── shared/
│   ├── models/                            ← Step 4
│   └── widgets/                           ✅ 6 widgets built
├── services/                              ← Step 9
└── l10n/
    └── app_en.arb                         ✅ Done (update in Step 3)
```

---

## Checklist for Starting Any New Project

- [ ] Copy boilerplate folder and rename
- [ ] Update `name:` and `description:` in `pubspec.yaml`
- [ ] Update brand colors in `lib/core/theme/colors.dart`
- [ ] Update localization strings in `lib/l10n/app_en.arb` for your domain
- [ ] Run `flutter gen-l10n` after updating strings
- [ ] Define domain models in `lib/shared/models/`
- [ ] Create dummy data factory in `lib/core/utils/dummy_data.dart`
- [ ] Set up Riverpod providers in `lib/core/providers/app_providers.dart`
- [ ] Define routes in `lib/app/router/app_router.dart`
- [x] Wire up `lib/main.dart` (change title only)
- [ ] Run on Chrome: `flutter run -d chrome`
- [ ] Build all UI screens with dummy data first
- [ ] Connect real backend after all screens are done

---

## Common Mistakes to Avoid

| ❌ Wrong | ✅ Correct |
|---------|----------|
| `color: Color(0xFF2563EB)` | `color: AppColors.primaryLight` |
| `padding: EdgeInsets.all(16)` | `padding: EdgeInsets.all(AppSpacing.lg)` |
| `style: TextStyle(fontSize: 24)` | `style: AppTextStyles.h3()` |
| `borderRadius: BorderRadius.circular(8)` | `borderRadius: AppRadius.mdRadius` |
| `duration: Duration(milliseconds: 300)` | `duration: AppDurations.medium` |
| `boxShadow: [BoxShadow(...)]` | `boxShadow: AppShadows.cardShadow` |

---

## Reading This Doc as Claude

If you are Claude and the user has given you this boilerplate, here is what has already been done:

- Flutter project created and configured
- All dependencies installed (riverpod, go_router, intl, form_validator)
- Chrome web support enabled
- English i18n setup complete with 100+ strings
- Centralized theme system complete (colors, spacing, typography, etc.)
- Context extensions and string extensions ready
- 6 reusable widgets built (AppButton, AppCard, AppAppBar, LoadingWidget, EmptyStateWidget, AppErrorWidget)

**Do NOT redo any of the above. Start from Step 2 (Customize Theme) and follow the steps in order.**

Ask the user:
1. What is the project name and description?
2. What is the brand/primary color?
3. What are the main features/screens?
4. What is the backend? (Supabase, Firebase, REST API, none yet?)

Then start building from Step 2 onwards.
