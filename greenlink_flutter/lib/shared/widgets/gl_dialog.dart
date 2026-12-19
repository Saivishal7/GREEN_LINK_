import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../theme/app_typography.dart';
import 'gl_button.dart';

/// Editorial modal dialog helper following the GreenLink design system.
class GlDialog extends StatelessWidget {
  final String title;
  final String message;
  final String confirmLabel;
  final String? cancelLabel;
  final VoidCallback? onConfirm;

  const GlDialog({
    super.key,
    required this.title,
    required this.message,
    this.confirmLabel = 'Continue',
    this.cancelLabel,
    this.onConfirm,
  });

  static Future<bool?> show(
    BuildContext context, {
    required String title,
    required String message,
    String confirmLabel = 'Continue',
    String? cancelLabel,
  }) {
    return showDialog<bool>(
      context: context,
      builder: (ctx) => GlDialog(
        title: title,
        message: message,
        confirmLabel: confirmLabel,
        cancelLabel: cancelLabel,
        onConfirm: () => Navigator.of(ctx).pop(true),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 440),
        child: Padding(
          padding: const EdgeInsets.all(AppTokens.spaceLg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: AppTypography.subheading(fontSize: 22),
              ),
              const SizedBox(height: AppTokens.spaceSm),
              Text(
                message,
                style: AppTypography.body(color: AppColors.charcoalMuted),
              ),
              const SizedBox(height: AppTokens.spaceLg),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  if (cancelLabel != null) ...[
                    GlButton(
                      label: cancelLabel!,
                      variant: GlButtonVariant.outline,
                      onPressed: () => Navigator.of(context).pop(false),
                    ),
                    const SizedBox(width: AppTokens.spaceSm),
                  ],
                  GlButton(
                    label: confirmLabel,
                    onPressed: onConfirm ?? () => Navigator.of(context).pop(true),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

