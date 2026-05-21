import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimens.dart';
import '../../core/theme/app_text_styles.dart';

/// Focus-aware input card with animated border glow and icon scale.
class InputCard extends StatefulWidget {
  final String title;
  final String unit;
  final String hint;
  final IconData icon;
  final ValueChanged<String> onChanged;

  const InputCard({
    super.key,
    required this.title,
    required this.unit,
    required this.hint,
    required this.icon,
    required this.onChanged,
  });

  @override
  State<InputCard> createState() => _InputCardState();
}

class _InputCardState extends State<InputCard> {
  final FocusNode _focusNode = FocusNode();
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(() => setState(() => _isFocused = _focusNode.hasFocus));
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final cardBg = theme.cardColor;
    final labelColor = _isFocused
        ? AppColors.primaryGreen
        : (isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary);
    final numberColor = isDark ? AppColors.darkTextMain : AppColors.lightTextMain;
    final hintColor = Colors.grey.withAlpha(AppColors.hintAlpha);
    final iconInactive = Colors.grey.withAlpha(
      isDark ? AppColors.iconInactiveAlphaDark : AppColors.iconInactiveAlphaLight,
    );

    return AnimatedContainer(
      duration: const Duration(milliseconds: AppDimens.durationFocus),
      curve: Curves.easeInOut,
      width: double.infinity,
      margin: const EdgeInsets.symmetric(vertical: 12),
      padding: const EdgeInsets.all(AppDimens.paddingCard),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(AppDimens.radiusCard),
        border: Border.all(
          color: _isFocused ? AppColors.primaryGreen : Colors.transparent,
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: _isFocused
                ? AppColors.primaryGreen.withAlpha(AppColors.hintAlpha)
                : Colors.black.withAlpha(
                    isDark ? AppColors.shadowAlphaDark : AppColors.shadowAlphaLight),
            spreadRadius: _isFocused ? 4 : 2,
            blurRadius: _isFocused ? 15 : 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            widget.unit.isEmpty
                ? widget.title
                : '${widget.title} (${widget.unit})',
            style: AppTextStyles.labels.copyWith(color: labelColor),
          ),
          const SizedBox(height: AppDimens.spacingSmall),
          TextField(
            focusNode: _focusNode,
            keyboardType: TextInputType.number,
            textAlign: TextAlign.center,
            style: AppTextStyles.inputNumber.copyWith(color: numberColor),
            cursorColor: AppColors.primaryGreen,
            decoration: InputDecoration(
              border: InputBorder.none,
              hintText: widget.hint,
              hintStyle: AppTextStyles.inputNumber.copyWith(color: hintColor),
              prefixIcon: AnimatedContainer(
                duration: const Duration(milliseconds: AppDimens.durationFocus),
                transform: Matrix4.diagonal3Values(
                  _isFocused ? AppDimens.scaleIconFocused : 1.0,
                  _isFocused ? AppDimens.scaleIconFocused : 1.0,
                  1.0,
                ),
                child: Icon(
                  widget.icon,
                  color: _isFocused ? AppColors.primaryGreen : iconInactive,
                  size: AppDimens.iconDefault,
                ),
              ),
            ),
            onChanged: widget.onChanged,
          ),
        ],
      ),
    );
  }
}
