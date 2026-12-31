# Theme System Guide

## Philosophy: Single Source of Truth

Every color, spacing value, font size, border radius, animation duration, and shadow in the entire app comes from ONE place: `lib/core/theme/`.

To change ANY design value — edit ONE file, and the **entire app updates automatically**.

---

## File Structure

```
lib/core/theme/
├── colors.dart         All colors
├── text_styles.dart    All typography
├── spacing.dart        All spacing & sizing
├── radius.dart         All border radius
├── durations.dart      All animation timings
├── shadows.dart        All shadows & elevation
├── app_theme.dart      Material 3 ThemeData (light & dark)
└── theme.dart          Master export (import this everywhere)
```

**Single import for everything:**
```dart
import 'package:yourapp/core/theme/theme.dart';
```

---

## Colors (`AppColors`)

### Light Mode
| Token | Color | Hex |
|-------|-------|-----|
| `primaryLight` | Brand blue | `#2563EB` |
| `secondaryLight` | Accent amber | `#F59E0B` |
| `errorLight` | Error red | `#DC2626` |
| `successLight` | Success green | `#16A34A` |
| `warningLight` | Warning orange | `#F97316` |
| `textPrimaryLight` | Main text | `#1F2937` |
| `textSecondaryLight` | Muted text | `#6B7280` |
| `textTertiaryLight` | Placeholder | `#9CA3AF` |
| `backgroundLight` | Page background | `#FFFFFF` |
| `surfaceLight` | Card background | `#F9FAFB` |
| `borderLight` | Borders | `#E5E7EB` |

### Dark Mode
| Token | Color | Hex |
|-------|-------|-----|
| `primaryDark` | Brand blue | `#3B82F6` |
| `backgroundDark` | Page background | `#1F2937` |
| `surfaceDark` | Card background | `#111827` |
| `borderDark` | Borders | `#374151` |
| `textPrimaryDark` | Main text | `#F9FAFB` |

### Usage
```dart
// Static usage (when you know the mode):
color: AppColors.primaryLight

// Dynamic usage (adapts to light/dark):
color: AppColors.getPrimary(isDark)
color: AppColors.getTextPrimary(isDark)
color: AppColors.getBackground(isDark)
```

### ⚠️ To change the brand color:
Edit ONE line in `colors.dart`:
```dart
static const Color primaryLight = Color(0xFF2563EB); // ← Change this
```
Every button, AppBar, link, and focused field updates instantly.

---

## Typography (`AppTextStyles`)

### Style Scale
| Token | Size | Weight | Usage |
|-------|------|--------|-------|
| `h1()` | 32sp | Bold | Page titles |
| `h2()` | 28sp | Bold | Section titles |
| `h3()` | 24sp | SemiBold | Sub-section titles |
| `h4()` | 20sp | SemiBold | Card headings |
| `h5()` | 18sp | SemiBold | Group headings |
| `bodyLarge()` | 16sp | Regular | Main body text |
| `bodyMedium()` | 14sp | Regular | Supporting text |
| `bodySmall()` | 12sp | Regular | Captions |
| `labelLarge()` | 14sp | Medium | Labels, chips |
| `labelMedium()` | 12sp | Medium | Small labels |
| `labelSmall()` | 10sp | Medium | Tiny labels |
| `button()` | 14sp | SemiBold | Button text |
| `caption()` | 11sp | Regular | Photo captions |

### Usage
```dart
// In widgets:
Text('Page Title', style: AppTextStyles.h1(isDark: context.isDarkMode))
Text('Body copy', style: AppTextStyles.bodyMedium(isDark: context.isDarkMode))
Text('Label', style: AppTextStyles.labelSmall(isDark: context.isDarkMode))

// Theme already applies these to Material components:
// Text widget defaults to bodyMedium
// AppBar title defaults to h5
```

### ⚠️ To change font sizes globally:
Edit `text_styles.dart`:
```dart
static TextStyle h1({bool isDark = false}) => TextStyle(
  fontSize: 32, // ← Change this. All h1 text everywhere updates.
  ...
);
```

---

## Spacing (`AppSpacing`)

### Base Scale
| Token | Value | Use For |
|-------|-------|---------|
| `xs` | 4dp | Tiny gaps, icon padding |
| `sm` | 8dp | Small gaps between elements |
| `md` | 12dp | Medium gaps |
| `lg` | 16dp | Standard padding (most common) |
| `xl` | 20dp | Larger gaps |
| `xxl` | 24dp | Section spacing |
| `xxxl` | 32dp | Large section gaps |
| `huge` | 48dp | Top-level section spacing |

### Component Sizes
| Token | Value | Use For |
|-------|-------|---------|
| `buttonHeightSmall` | 36dp | Small buttons |
| `buttonHeightMedium` | 44dp | Standard buttons |
| `buttonHeightLarge` | 52dp | Large CTA buttons |
| `screenPadding` | 16dp | Horizontal page padding |
| `cardPadding` | 16dp | Card inner padding |

### Usage
```dart
// Padding
Padding(
  padding: EdgeInsets.all(AppSpacing.lg),      // 16dp all sides
  padding: EdgeInsets.symmetric(
    horizontal: AppSpacing.lg,                  // 16dp horizontal
    vertical: AppSpacing.sm,                    // 8dp vertical
  ),
)

// Sized gaps
SizedBox(height: AppSpacing.sm)     // 8dp vertical gap
SizedBox(width: AppSpacing.lg)      // 16dp horizontal gap

// Minimum size
minimumSize: Size(0, AppSpacing.buttonHeightMedium)  // 44dp height
```

---

## Border Radius (`AppRadius`)

### Values
| Token | Value | Use For |
|-------|-------|---------|
| `none` | 0dp | Square corners |
| `xs` | 4dp | Subtle rounding |
| `sm` | 6dp | Input fields |
| `md` | 8dp | Cards, buttons |
| `lg` | 12dp | Modals, dialogs |
| `xl` | 16dp | Large panels |
| `xxl` | 24dp | Bottom sheets |
| `full` | 999dp | Circles, pills |

### Pre-built BorderRadius objects
| Token | Equivalent |
|-------|-----------|
| `buttonRadius` | `mdRadius` (8dp) |
| `cardRadius` | `mdRadius` (8dp) |
| `inputRadius` | `smRadius` (6dp) |
| `modalRadius` | `lgRadius` (12dp) |
| `chipRadius` | `mdRadius` (8dp) |

### Usage
```dart
// BorderRadius objects (most common):
borderRadius: AppRadius.mdRadius       // All corners 8dp
borderRadius: AppRadius.cardRadius     // Semantic alias

// Double values (when building custom BorderRadius):
borderRadius: BorderRadius.only(
  topLeft: Radius.circular(AppRadius.md),
  topRight: Radius.circular(AppRadius.md),
)
```

---

## Animation Durations (`AppDurations`)

### Values
| Token | Duration | Use For |
|-------|----------|---------|
| `fast` | 100ms | Button press, hover |
| `normal` | 200ms | Most UI transitions |
| `medium` | 300ms | Page transitions |
| `slow` | 500ms | Complex animations |
| `verySlow` | 1000ms | Attention-grabbing |

### Component-Specific
| Token | Value | Use For |
|-------|-------|---------|
| `pageTransition` | 300ms | Route animations |
| `buttonPress` | 100ms | Button feedback |
| `listItemAnimation` | 200ms | List items appearing |
| `modalAnimation` | 300ms | Modals opening |
| `successAnimation` | 2000ms | Success states |

### Usage
```dart
AnimatedContainer(
  duration: AppDurations.normal,
  ...
)

// Page transitions
transitionDuration: AppDurations.pageTransition
```

---

## Shadows (`AppShadows`)

### Values
| Token | Opacity | Blur | Use For |
|-------|---------|------|---------|
| `shadowSm` | 5% | 2px | Subtle, input fields |
| `shadowMd` | 8% | 4px | Cards, buttons |
| `shadowLg` | 12% | 8px | Elevated panels |
| `shadowXl` | 14% | 16px | Modals, dropdowns |
| `shadowXxl` | 16% | 24px | Top-level panels |

### Component-Specific
| Token | Maps To | Use For |
|-------|---------|---------|
| `cardShadow` | `shadowMd` | Cards |
| `buttonShadow` | `shadowSm` | Buttons |
| `modalShadow` | `shadowXl` | Modals |
| `appBarShadow` | `shadowSm` | App bar |
| `bottomNavShadow` | `shadowMd` | Bottom nav |

### Usage
```dart
Container(
  decoration: BoxDecoration(
    boxShadow: AppShadows.cardShadow,
    borderRadius: AppRadius.cardRadius,
  ),
)
```

---

## Theme Configuration (`app_theme.dart`)

### `buildLightTheme()` and `buildDarkTheme()`

Both functions build complete Material 3 ThemeData using only constants. They configure:

- `ColorScheme` (from AppColors)
- `AppBarTheme` (colors, text style from AppTextStyles)
- `ElevatedButtonTheme` (sizing from AppSpacing, radius from AppRadius)
- `OutlinedButtonTheme`
- `TextButtonTheme`
- `CardTheme` (radius, border from AppColors)
- `InputDecorationTheme` (padding, radius, border colors)
- `TextTheme` (h1-h5, body, labels — all from AppTextStyles)
- `DividerTheme`
- `CheckboxTheme`
- `RadioTheme`

### Usage in `main.dart`:
```dart
MaterialApp.router(
  theme: buildLightTheme(),
  darkTheme: buildDarkTheme(),
  themeMode: ref.watch(themeProvider),
  ...
)
```

---

## Common Patterns

### Dark Mode Aware Widget
```dart
import 'package:yourapp/core/theme/theme.dart';
import 'package:yourapp/core/extensions/context_extensions.dart';

class MyWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    return Container(
      color: AppColors.getSurface(isDark),
      padding: EdgeInsets.all(AppSpacing.lg),
      child: Text(
        'Hello',
        style: AppTextStyles.bodyLarge(isDark: isDark),
      ),
    );
  }
}
```

### Reusable Button
```dart
ElevatedButton(
  style: ElevatedButton.styleFrom(
    backgroundColor: AppColors.primaryLight,
    minimumSize: Size(double.infinity, AppSpacing.buttonHeightMedium),
    shape: RoundedRectangleBorder(borderRadius: AppRadius.buttonRadius),
    textStyle: AppTextStyles.button(),
  ),
  onPressed: () {},
  child: Text('Click Me'),
)
```

### Card with Shadow
```dart
Container(
  decoration: BoxDecoration(
    color: AppColors.surfaceLight,
    borderRadius: AppRadius.cardRadius,
    boxShadow: AppShadows.cardShadow,
    border: Border.all(color: AppColors.borderLight),
  ),
  padding: EdgeInsets.all(AppSpacing.cardPadding),
  child: ...
)
```

---

## Changing Brand Colors

1. Open `lib/core/theme/colors.dart`
2. Change `primaryLight` and `primaryDark`:
   ```dart
   static const Color primaryLight = Color(0xFF2563EB); // ← New hex code
   static const Color primaryDark = Color(0xFF3B82F6);  // ← New hex code (darker shade)
   ```
3. Hot reload → entire app updates

That's it. No other files need to change.
