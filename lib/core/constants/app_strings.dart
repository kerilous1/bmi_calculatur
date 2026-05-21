/// All user-facing strings — zero hardcoded strings elsewhere in the codebase.
class AppStrings {
  AppStrings._();

  // ── App ──
  static const String appTitle = 'BMI Calculator';

  // ── Home Screen ──
  static const String chooseGender = 'Choose your gender';
  static const String male = 'Male';
  static const String female = 'Female';
  static const String continueBtn = 'Continue';

  // ── Input Screen ──
  static const String enterData = 'Enter Your Data';
  static const String age = 'Age';
  static const String height = 'Height';
  static const String weight = 'Weight';
  static const String unitCm = 'cm';
  static const String unitKg = 'kg';
  static const String hintAge = '25';
  static const String hintHeight = '170';
  static const String hintWeight = '70';
  static const String calculateBtn = 'CALCULATE';

  // ── Validation ──
  static const String errorAge = 'Invalid Age! Please enter a valid age.';
  static const String errorHeight =
      'Invalid Height! Must be between 30cm and 220cm.';
  static const String errorWeight =
      'Invalid Weight! Must be greater than 2kg.';

  // ── Result Screen ──
  static const String yourResult = 'Your Result';
  static const String bmiLabel = 'BMI';
  static const String recalculateBtn = 'RECALCULATE';

  // ── BMI Categories ──
  static const String underweight = 'Underweight';
  static const String normal = 'Normal';
  static const String overweight = 'Overweight';
  static const String obese = 'Obese';

  // ── Health Tips ──
  static const String tipUnderweight =
      'Try to increase your caloric intake with nutrient-rich foods.';
  static const String tipNormal =
      'Great job! Maintain your healthy lifestyle with balanced nutrition.';
  static const String tipOverweight =
      'A balanced diet and regular exercise can help you reach a healthier weight.';
  static const String tipObese =
      'Consider consulting a healthcare provider for a personalized plan.';

  // ── Theme Toggle ──
  static const String switchToLight = 'Switch to Light Mode';
  static const String switchToDark = 'Switch to Dark Mode';
}
