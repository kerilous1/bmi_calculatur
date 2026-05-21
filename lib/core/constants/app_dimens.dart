/// All dimensions, durations, and numeric constants.
class AppDimens {
  AppDimens._();

  // ── Border Radii ──
  static const double radiusCard = 20.0;
  static const double radiusGenderCard = 25.0;
  static const double radiusButton = 20.0;
  static const double radiusBadge = 30.0;
  static const double radiusSnackBar = 12.0;

  // ── Sizes ──
  static const double buttonHeight = 65.0;
  static const double genderCardHeight = 120.0;
  static const double gaugeSize = 260.0;
  static const double iconDefault = 30.0;
  static const double iconGender = 50.0;
  static const double iconGenderSelected = 55.0;

  // ── Spacing ──
  static const double paddingScreen = 20.0;
  static const double paddingCard = 20.0;
  static const double paddingButton = 15.0;
  static const double spacingSmall = 10.0;
  static const double spacingMedium = 20.0;
  static const double spacingLarge = 30.0;

  // ── Animation Durations (ms) ──
  static const int durationPress = 100;
  static const int durationBounce = 200;
  static const int durationFocus = 300;
  static const int durationSelection = 350;
  static const int durationEntrance = 600;
  static const int durationPageTransition = 400;
  static const int durationPageReverse = 300;
  static const int durationGauge = 1800;
  static const int durationGaugeDelay = 300;
  static const int durationShimmer = 2000;
  static const int durationShimmerRepeat = 3000;
  static const int durationThemeSwitch = 300;

  // ── Scale Factors ──
  static const double scalePressTarget = 0.95;
  static const double scaleIconFocused = 1.1;

  // ── Gauge ──
  static const double gaugeMaxBmi = 50.0;
  static const double gaugeStartDeg = 135.0;
  static const double gaugeSweepDeg = 270.0;
  static const double gaugeStrokeWidth = 14.0;
  static const double gaugePadding = 18.0;
  static const double gaugeMarkerInset = 12.0;
  static const double gaugeDotOuter = 10.0;
  static const double gaugeDotMiddle = 6.0;
  static const double gaugeDotInner = 3.0;
  static const double gaugeBlurSigma = 8.0;
  static const List<double> gaugeMarkers = [10, 18.5, 25, 30, 40];

  // ── Validation Limits ──
  static const int ageMin = 1;
  static const int ageMax = 120;
  static const int heightMin = 31;
  static const int heightMax = 220;
  static const int weightMin = 3;
}
