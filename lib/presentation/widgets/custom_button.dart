import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimens.dart';
import '../../core/theme/app_text_styles.dart';

/// Full-width gradient button with press-scale and shimmer sweep animations.
class CustomButton extends StatefulWidget {
  final String title;
  final VoidCallback onTap;

  const CustomButton({super.key, required this.title, required this.onTap});

  @override
  State<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton>
    with TickerProviderStateMixin {
  late final AnimationController _pressCtrl;
  late final Animation<double> _scaleAnim;
  late final AnimationController _shimmerCtrl;
  late final Animation<double> _shimmerAnim;

  @override
  void initState() {
    super.initState();

    // Scale down on press
    _pressCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: AppDimens.durationPress),
    );
    _scaleAnim = Tween(begin: 1.0, end: AppDimens.scalePressTarget).animate(
      CurvedAnimation(parent: _pressCtrl, curve: Curves.easeInOut),
    );

    // Shimmer sweep across the button surface
    _shimmerCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: AppDimens.durationShimmer),
    )..repeat(
        period: const Duration(milliseconds: AppDimens.durationShimmerRepeat));
    _shimmerAnim = Tween(begin: -1.0, end: 2.0).animate(
      CurvedAnimation(parent: _shimmerCtrl, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _pressCtrl.dispose();
    _shimmerCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _pressCtrl.forward(),
      onTapUp: (_) {
        _pressCtrl.reverse();
        widget.onTap();
      },
      onTapCancel: () => _pressCtrl.reverse(),
      child: ScaleTransition(
        scale: _scaleAnim,
        child: AnimatedBuilder(
          animation: _shimmerAnim,
          builder: (context, _) {
            return Container(
              width: double.infinity,
              height: AppDimens.buttonHeight,
              margin: const EdgeInsets.symmetric(
                horizontal: AppDimens.paddingButton,
                vertical: AppDimens.paddingScreen,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppDimens.radiusButton),
                // Always green — independent of theme brightness.
                gradient: const LinearGradient(
                  colors: [
                    AppColors.primaryGreen,
                    AppColors.primaryGreenDark,
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color:
                        AppColors.primaryGreen.withAlpha(AppColors.glowAlpha),
                    spreadRadius: 2,
                    blurRadius: 15,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(AppDimens.radiusButton),
                child: Stack(
                  children: [
                    // Shimmer overlay — transparent gradient, no solid fill.
                    Positioned.fill(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment(_shimmerAnim.value - 1, 0),
                            end: Alignment(_shimmerAnim.value, 0),
                            colors: [
                              Colors.white.withAlpha(0),
                              Colors.white.withAlpha(AppColors.shimmerAlpha),
                              Colors.white.withAlpha(0),
                            ],
                          ),
                        ),
                      ),
                    ),
                    // Always-white text
                    Center(
                      child: Text(
                        widget.title,
                        style: AppTextStyles.buttonText,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
