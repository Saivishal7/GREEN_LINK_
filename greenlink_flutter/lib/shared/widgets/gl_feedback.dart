import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../theme/app_typography.dart';
import 'gl_button.dart';
import 'gl_card.dart';

/// Branded loading indicator with optional descriptive label.
class GlLoadingIndicator extends StatelessWidget {
  final String? label;

  const GlLoadingIndicator({super.key, this.label});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(
            width: 32,
            height: 32,
            child: CircularProgressIndicator(
              strokeWidth: 3,
              valueColor: AlwaysStoppedAnimation<Color>(AppColors.vermilion),
              backgroundColor: AppColors.ivorySubtle,
            ),
          ),
          if (label != null) ...[
            const SizedBox(height: AppTokens.spaceMd),
            Text(
              label!,
              style: AppTypography.label(color: AppColors.charcoalMuted),
            ),
          ],
        ],
      ),
    );
  }
}

/// Recoverable error state card with optional retry action.
class GlErrorState extends StatelessWidget {
  final String title;
  final String message;
  final VoidCallback? onRetry;

  const GlErrorState({
    super.key,
    this.title = 'Something went wrong',
    required this.message,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return GlCard(
      backgroundColor: AppColors.errorSurface,
      borderColor: AppColors.error,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.error_outline, color: AppColors.error, size: 20),
              const SizedBox(width: AppTokens.spaceSm),
              Expanded(
                child: Text(
                  title,
                  style: AppTypography.subheading(
                    fontSize: 18,
                    color: AppColors.error,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppTokens.spaceSm),
          Text(
            message,
            style: AppTypography.body(color: AppColors.charcoal),
          ),
          if (onRetry != null) ...[
            const SizedBox(height: AppTokens.spaceMd),
            GlButton(
              label: 'Try Again',
              variant: GlButtonVariant.outline,
              icon: Icons.refresh,
              onPressed: onRetry,
            ),
          ],
        ],
      ),
    );
  }
}

