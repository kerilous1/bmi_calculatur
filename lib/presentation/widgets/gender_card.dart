import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimens.dart';
import '../../core/theme/app_text_styles.dart';

/// Animated gender selection card with bounce tap and smooth color transitions.
class GenderCard extends StatefulWidget {
  final String title;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const GenderCard({
    super.key,
    required this.title,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  State<GenderCard> createState() => _GenderCardState();
}

class _GenderCardState extends State<GenderCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _bounceCtrl;
  late final Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _bounceCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: AppDimens.durationBounce),
    );
    _scaleAnim = Tween(begin: 1.0, end: AppDimens.scalePressTarget).animate(
      CurvedAnimation(parent: _bounceCtrl, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _bounceCtrl.dispose();
    super.dispose();
  }

  void _handleTap() {
    _bounceCtrl.forward().then((_) => _bounceCtrl.reverse());
    widget.onTap();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final neutralBg = isDark ? AppColors.darkCard : AppColors.lightCardNeutral;
    final textColor =
        isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary;

    return GestureDetector(
      onTap: _handleTap,
      child: ScaleTransition(
        scale: _scaleAnim,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: AppDimens.durationSelection),
          curve: Curves.easeOutCubic,
          width: double.infinity,
          height: AppDimens.genderCardHeight,
          margin: const EdgeInsets.symmetric(
            horizontal: AppDimens.paddingScreen,
            vertical: AppDimens.spacingSmall,
          ),
          decoration: BoxDecoration(
            color: widget.isSelected ? AppColors.primaryGreen : neutralBg,
            borderRadius: BorderRadius.circular(AppDimens.radiusGenderCard),
            border: Border.all(
              color: widget.isSelected
                  ? AppColors.primaryGreen
                  : Colors.transparent,
              width: 2,
            ),
            boxShadow: [
              BoxShadow(
                color: widget.isSelected
                    ? AppColors.primaryGreen.withAlpha(AppColors.glowAlpha)
                    : Colors.black.withAlpha(13),
                spreadRadius: widget.isSelected ? 2 : 1,
                blurRadius: widget.isSelected ? 18 : 8,
                offset: Offset(0, widget.isSelected ? 6 : 3),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedSwitcher(
                duration: const Duration(milliseconds: AppDimens.durationFocus),
                child: Icon(
                  widget.icon,
                  key: ValueKey(widget.isSelected),
                  size: widget.isSelected
                      ? AppDimens.iconGenderSelected
                      : AppDimens.iconGender,
                  color: widget.isSelected ? Colors.white : textColor,
                ),
              ),
              const SizedBox(height: AppDimens.spacingSmall),
              Text(
                widget.title,
                style: AppTextStyles.labels.copyWith(
                  color: widget.isSelected ? Colors.white : textColor,
                  fontWeight:
                      widget.isSelected ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
