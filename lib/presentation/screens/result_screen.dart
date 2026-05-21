import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimens.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_text_styles.dart';
import '../../domain/bmi_calculator.dart';
import '../widgets/bmi_gauge.dart';
import '../widgets/custom_button.dart';

class ResultScreen extends StatefulWidget {
  final int height;
  final int weight;

  const ResultScreen({super.key, required this.height, required this.weight});

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animCtrl;
  late final Animation<double> _gaugeAnim;
  late final Animation<double> _fadeAnim;
  late final BmiResult _result;

  @override
  void initState() {
    super.initState();
    _result = BmiCalculator(
      height: widget.height,
      weight: widget.weight,
    ).calculate();

    _animCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: AppDimens.durationGauge),
    );

    // Gauge animates from 0 → clamped BMI with elastic overshoot
    final target = _result.value.clamp(0.0, AppDimens.gaugeMaxBmi);
    _gaugeAnim = Tween(begin: 0.0, end: target).animate(
      CurvedAnimation(
        parent: _animCtrl,
        curve: const Interval(0.0, 0.8, curve: Curves.elasticOut),
      ),
    );

    // Status text fades in during the second half of the animation
    _fadeAnim = Tween(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animCtrl,
        curve: const Interval(0.4, 1.0, curve: Curves.easeOut),
      ),
    );

    Future.delayed(
      const Duration(milliseconds: AppDimens.durationGaugeDelay),
      () {
        if (mounted) _animCtrl.forward();
      },
    );
  }

  @override
  void dispose() {
    _animCtrl.dispose();
    super.dispose();
  }

  /// Maps domain BmiCategory → presentation color.
  Color _colorForCategory(BmiCategory cat) {
    switch (cat) {
      case BmiCategory.obese:
        return AppColors.statusRed;
      case BmiCategory.overweight:
        return AppColors.statusOrange;
      case BmiCategory.normal:
        return AppColors.primaryGreen;
      case BmiCategory.underweight:
        return AppColors.statusBlue;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final resultColor = _colorForCategory(_result.category);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios,
              color: theme.appBarTheme.iconTheme?.color),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(AppStrings.yourResult, style: AppTextStyles.barTitle),
      ),
      body: SafeArea(
        child: Column(
          children: [
            const Spacer(flex: 1),

            // ── Animated BMI Gauge ──
            AnimatedBuilder(
              animation: _animCtrl,
              builder: (context, _) {
                return Stack(
                  alignment: Alignment.center,
                  children: [
                    BmiGauge(
                      currentBmi: _gaugeAnim.value,
                      gaugeColor: resultColor,
                      trackColor: isDark
                          ? Colors.white.withAlpha(25)
                          : Colors.grey.withAlpha(40),
                    ),
                    // Counting number inside the gauge
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          _gaugeAnim.value.toStringAsFixed(1),
                          style: GoogleFonts.poppins(
                            fontSize: 56,
                            fontWeight: FontWeight.bold,
                            color: resultColor,
                            height: 1.1,
                          ),
                        ),
                        Text(
                          AppStrings.bmiLabel,
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: theme.colorScheme.onSurface.withAlpha(140),
                            letterSpacing: 3,
                          ),
                        ),
                      ],
                    ),
                  ],
                );
              },
            ),

            const SizedBox(height: AppDimens.spacingLarge),

            // ── Status badge & health tip (fade in) ──
            FadeTransition(
              opacity: _fadeAnim,
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 28, vertical: 10),
                    decoration: BoxDecoration(
                      color: resultColor.withAlpha(30),
                      borderRadius:
                          BorderRadius.circular(AppDimens.radiusBadge),
                      border: Border.all(
                        color: resultColor.withAlpha(AppColors.glowAlpha),
                        width: 1.5,
                      ),
                    ),
                    child: Text(
                      _result.label,
                      style: GoogleFonts.poppins(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: resultColor,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40),
                    child: Text(
                      _result.tip,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: theme.colorScheme.onSurface.withAlpha(160),
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const Spacer(flex: 2),

            CustomButton(
              title: AppStrings.recalculateBtn,
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  }
}
