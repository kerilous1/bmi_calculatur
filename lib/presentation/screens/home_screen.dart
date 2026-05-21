import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimens.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/theme_notifier.dart';
import '../widgets/custom_button.dart';
import '../widgets/gender_card.dart';
import 'input_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  String selectedGender = AppStrings.male;

  late final AnimationController _entranceCtrl;
  late final Animation<double> _fadeAnim;
  late final Animation<Offset> _slideAnim;

  @override
  void initState() {
    super.initState();
    _entranceCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: AppDimens.durationEntrance),
    );
    _fadeAnim = Tween(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _entranceCtrl, curve: Curves.easeOut),
    );
    _slideAnim = Tween(
      begin: const Offset(0, 0.08),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _entranceCtrl, curve: Curves.easeOutCubic),
    );
    _entranceCtrl.forward();
  }

  @override
  void dispose() {
    _entranceCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(AppStrings.appTitle, style: AppTextStyles.barTitle),
        actions: [_ThemeToggleButton()],
      ),
      body: FadeTransition(
        opacity: _fadeAnim,
        child: SlideTransition(
          position: _slideAnim,
          child: Column(
            children: [
              const SizedBox(height: AppDimens.spacingMedium),
              Text(
                AppStrings.chooseGender,
                style: AppTextStyles.labels.copyWith(
                  color: Theme.of(context)
                      .colorScheme
                      .onSurface
                      .withAlpha(180),
                ),
              ),
              const SizedBox(height: AppDimens.spacingMedium),
              Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: AppDimens.paddingButton),
                child: Column(
                  children: [
                    GenderCard(
                      title: AppStrings.male,
                      icon: Icons.male,
                      isSelected: selectedGender == AppStrings.male,
                      onTap: () =>
                          setState(() => selectedGender = AppStrings.male),
                    ),
                    GenderCard(
                      title: AppStrings.female,
                      icon: Icons.female,
                      isSelected: selectedGender == AppStrings.female,
                      onTap: () =>
                          setState(() => selectedGender = AppStrings.female),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              CustomButton(
                title: AppStrings.continueBtn,
                onTap: () => Navigator.push(
                  context,
                  _slideRoute(
                    InputScreen(selectedGender: selectedGender),
                    const Offset(1.0, 0), // slide from right
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Reusable animated page route (DRY) ──────────────────────────────────────
/// Creates a slide + fade page transition.
/// [beginOffset] controls direction: (1,0) = right, (0,0.15) = bottom.
Route _slideRoute(Widget page, Offset beginOffset) {
  return PageRouteBuilder(
    transitionDuration:
        const Duration(milliseconds: AppDimens.durationPageTransition),
    reverseTransitionDuration:
        const Duration(milliseconds: AppDimens.durationPageReverse),
    pageBuilder: (context, animation, secondaryAnimation) => page,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final offset = Tween(begin: beginOffset, end: Offset.zero).animate(
        CurvedAnimation(parent: animation, curve: Curves.easeOutCubic),
      );
      return SlideTransition(
        position: offset,
        child: FadeTransition(opacity: animation, child: child),
      );
    },
  );
}

// ── Theme toggle icon button ────────────────────────────────────────────────
class _ThemeToggleButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeNotifier,
      builder: (context, mode, _) {
        final isDark = mode == ThemeMode.dark;
        return IconButton(
          tooltip: isDark ? AppStrings.switchToLight : AppStrings.switchToDark,
          onPressed: () => themeNotifier.toggleTheme(),
          icon: AnimatedSwitcher(
            duration:
                const Duration(milliseconds: AppDimens.durationThemeSwitch),
            transitionBuilder: (child, anim) => RotationTransition(
              turns: Tween(begin: 0.75, end: 1.0).animate(anim),
              child: FadeTransition(opacity: anim, child: child),
            ),
            child: Icon(
              isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
              key: ValueKey(isDark),
              color: AppColors.primaryGreen,
            ),
          ),
        );
      },
    );
  }
}
