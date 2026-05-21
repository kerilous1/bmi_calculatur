import 'dart:math';

import 'package:bmi_calculatur/core/constants/app_strings.dart';

/// Pure domain layer — zero Flutter imports.
/// Contains BMI calculation logic and result categorization.

enum BmiCategory { underweight, normal, overweight, obese }

/// Immutable result of a BMI calculation.
class BmiResult {
  final double value;
  final BmiCategory category;

  const BmiResult({required this.value, required this.category});

  /// Formatted BMI to one decimal place.
  String get formatted => value.toStringAsFixed(1);

  /// Human-readable category label.
  String get label {
    switch (category) {
      case BmiCategory.underweight:
        return AppStrings.underweight;
      case BmiCategory.normal:
        return AppStrings.normal;
      case BmiCategory.overweight:
        return AppStrings.overweight;
      case BmiCategory.obese:
        return AppStrings.obese;
    }
  }

  /// Contextual health tip for the user.
  String get tip {
    switch (category) {
      case BmiCategory.underweight:
        return AppStrings.tipUnderweight;
      case BmiCategory.normal:
        return AppStrings.tipNormal;
      case BmiCategory.overweight:
        return AppStrings.tipOverweight;
      case BmiCategory.obese:
        return AppStrings.tipObese;
    }
  }
}

/// Calculates BMI from height (cm) and weight (kg).
class BmiCalculator {
  final int height;
  final int weight;

  const BmiCalculator({required this.height, required this.weight});

  /// Standard formula: weight / (height_in_meters)²
  BmiResult calculate() {
    final double bmi = weight / pow(height / 100, 2);
    return BmiResult(value: bmi, category: _categorize(bmi));
  }

  static BmiCategory _categorize(double bmi) {
    if (bmi >= 30) return BmiCategory.obese;
    if (bmi >= 25) return BmiCategory.overweight;
    if (bmi >= 18.5) return BmiCategory.normal;
    return BmiCategory.underweight;
  }
}
