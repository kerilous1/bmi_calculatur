# 🧮 BMI Calculator

A premium Flutter BMI Calculator with animated gauge, dark/light theme toggle, and Clean Architecture.

## Architecture

```
lib/
├── main.dart                          # Entry point, theme wiring
├── core/
│   ├── constants/
│   │   ├── app_colors.dart            # All color constants (light, dark, semantic)
│   │   ├── app_strings.dart           # All user-facing strings
│   │   └── app_dimens.dart            # Dimensions, durations, validation limits
│   └── theme/
│       ├── app_theme.dart             # Light/Dark ThemeData factories
│       ├── app_text_styles.dart        # Poppins-based text styles
│       └── theme_notifier.dart        # ValueNotifier<ThemeMode> singleton
├── domain/
│   └── bmi_calculator.dart            # Pure logic: BmiCalculator, BmiResult, BmiCategory
└── presentation/
    ├── screens/
    │   ├── home_screen.dart           # Gender selection + theme toggle
    │   ├── input_screen.dart          # Age/Height/Weight input + validation
    │   └── result_screen.dart         # Animated gauge + result display
    └── widgets/
        ├── bmi_gauge.dart             # CustomPainter 270° arc gauge
        ├── custom_button.dart         # Gradient button with shimmer + press scale
        ├── gender_card.dart           # Animated selection card with bounce
        └── input_card.dart            # Focus-aware card with glow border
```

**Layers:**
- **`core/`** — Constants, theme data, and app-wide config. No business logic.
- **`domain/`** — Pure Dart. Zero Flutter imports. BMI formula + categorization.
- **`presentation/`** — All UI: screens, widgets, animations, and navigation.

## Features

- 🌓 Dark/Light theme toggle (ValueNotifier, no external packages)
- 🎯 Animated BMI gauge (CustomPainter, elastic overshoot animation)
- 💫 Shimmer button, bounce cards, slide+fade page transitions
- ✅ Input validation with floating SnackBars
- 🏥 Color-coded results with health tips (Underweight/Normal/Overweight/Obese)
- 🔤 Google Fonts (Poppins)
- 🚫 Zero hardcoded values — all constants extracted

## Screenshots

| Light | Dark |
|:-----:|:----:|
| ![Home](screenshots/home_light.png) | ![Home](screenshots/home_dark.png) |
| ![Input](screenshots/input_light.png) | ![Input](screenshots/input_dark.png) |
| ![Result](screenshots/result_light.png) | ![Result](screenshots/result_dark.png) |

> Create a `screenshots/` folder and add your images.

## Getting Started

```bash
git clone https://github.com/YOUR_USERNAME/bmi_calculatur.git
cd bmi_calculatur
flutter pub get
flutter run
```

Requires Flutter ≥ 3.11.0.
