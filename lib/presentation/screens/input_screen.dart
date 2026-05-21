import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimens.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_text_styles.dart';
import '../widgets/custom_button.dart';
import '../widgets/input_card.dart';
import 'result_screen.dart';

class InputScreen extends StatefulWidget {
  final String selectedGender;
  const InputScreen({super.key, required this.selectedGender});
  @override
  State<InputScreen> createState() => _InputScreenState();
}

class _InputScreenState extends State<InputScreen> {
  int age = 0;
  int height = 0;
  int weight = 0;

  /// Shows a floating red error snackbar — DRY helper.
  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.statusRed,
      ),
    );
  }

  void _onCalculate() {
    if (age < AppDimens.ageMin || age > AppDimens.ageMax) {
      _showError(AppStrings.errorAge);
    } else if (height < AppDimens.heightMin || height > AppDimens.heightMax) {
      _showError(AppStrings.errorHeight);
    } else if (weight < AppDimens.weightMin) {
      _showError(AppStrings.errorWeight);
    } else {
      Navigator.push(
        context,
        _slideUpRoute(ResultScreen(height: height, weight: weight)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios,
              color: theme.appBarTheme.iconTheme?.color),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(AppStrings.enterData, style: AppTextStyles.barTitle),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                  horizontal: AppDimens.paddingScreen),
              child: Column(
                children: [
                  const SizedBox(height: AppDimens.spacingSmall),
                  InputCard(
                    title: AppStrings.age,
                    unit: '',
                    hint: AppStrings.hintAge,
                    icon: Icons.cake,
                    onChanged: (v) => age = int.tryParse(v) ?? 0,
                  ),
                  InputCard(
                    title: AppStrings.height,
                    unit: AppStrings.unitCm,
                    hint: AppStrings.hintHeight,
                    icon: Icons.height,
                    onChanged: (v) => height = int.tryParse(v) ?? 0,
                  ),
                  InputCard(
                    title: AppStrings.weight,
                    unit: AppStrings.unitKg,
                    hint: AppStrings.hintWeight,
                    icon: Icons.monitor_weight_outlined,
                    onChanged: (v) => weight = int.tryParse(v) ?? 0,
                  ),
                ],
              ),
            ),
          ),
          CustomButton(title: AppStrings.calculateBtn, onTap: _onCalculate),
        ],
      ),
    );
  }
}

// ── Slide-up page route ─────────────────────────────────────────────────────
Route _slideUpRoute(Widget page) {
  return PageRouteBuilder(
    transitionDuration:
        const Duration(milliseconds: AppDimens.durationPageTransition),
    reverseTransitionDuration:
        const Duration(milliseconds: AppDimens.durationPageReverse),
    pageBuilder: (context, animation, secondaryAnimation) => page,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final offset = Tween(
        begin: const Offset(0, 0.15),
        end: Offset.zero,
      ).animate(
        CurvedAnimation(parent: animation, curve: Curves.easeOutCubic),
      );
      return SlideTransition(
        position: offset,
        child: FadeTransition(opacity: animation, child: child),
      );
    },
  );
}
