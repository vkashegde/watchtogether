import 'package:flutter/material.dart';
import 'package:watch_together/core/theme/app_colors.dart';

/// A primary/secondary button with a built-in busy state, so no feature
/// hand-rolls `isLoading ? CircularProgressIndicator : Text(...)` and a
/// button can't be tapped twice while a request is already in flight.
class AppButton extends StatelessWidget {
  const AppButton({
    required this.label,
    required this.onPressed,
    super.key,
    this.isLoading = false,
    this.variant = AppButtonVariant.primary,
    this.icon,
    this.expand = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final AppButtonVariant variant;
  final Widget? icon;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final isDisabled = isLoading || onPressed == null;
    final spinnerColor =
        variant == AppButtonVariant.primary ? AppColors.textOnAccent : AppColors.primary;
    final child = isLoading
        ? SizedBox(
            height: 18,
            width: 18,
            child: CircularProgressIndicator(strokeWidth: 2.2, color: spinnerColor),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[icon!, const SizedBox(width: 8)],
              Text(label),
            ],
          );

    final button = switch (variant) {
      AppButtonVariant.primary => ElevatedButton(
          onPressed: isDisabled ? null : onPressed,
          child: child,
        ),
      AppButtonVariant.outlined => OutlinedButton(
          onPressed: isDisabled ? null : onPressed,
          child: child,
        ),
    };

    return expand ? SizedBox(width: double.infinity, child: button) : button;
  }
}

enum AppButtonVariant { primary, outlined }
