import 'package:flutter/material.dart';

import '../../core/data/app_error.dart';
import '../../core/data/data_result.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../theme/app_typography.dart';
import 'gl_button.dart';
import 'gl_card.dart';
import 'gl_feedback.dart';

/// Reusable empty state card following the GreenLink Editorial Brutalism system.
class GlEmptyState extends StatelessWidget {
  final String title;
  final String message;
  final IconData icon;
  final String? actionLabel;
  final VoidCallback? onAction;

  const GlEmptyState({
    super.key,
    required this.title,
    required this.message,
    this.icon = Icons.inbox_outlined,
    this.actionLabel,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return GlCard(
      backgroundColor: AppColors.white,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: AppTokens.spaceLg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 34, color: AppColors.charcoalMuted),
              const SizedBox(height: AppTokens.spaceSm),
              Text(
                title,
                textAlign: TextAlign.center,
                style: AppTypography.subheading(fontSize: 18),
              ),
              const SizedBox(height: 6),
              Text(
                message,
                textAlign: TextAlign.center,
                style: AppTypography.body(color: AppColors.charcoalMuted),
              ),
              if (actionLabel != null && onAction != null) ...[
                const SizedBox(height: AppTokens.spaceMd),
                GlButton(
                  label: actionLabel!,
                  variant: GlButtonVariant.outline,
                  onPressed: onAction,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Reusable async state builder handling loading, empty, error, and loaded views.
class GlAsyncStateView<T> extends StatelessWidget {
  final AsyncViewState<T> state;
  final Widget Function(BuildContext context, T data) builder;
  final String loadingLabel;
  final String emptyTitle;
  final String emptyMessage;
  final VoidCallback? onRetry;
  final VoidCallback? onSwitchToDemo;

  const GlAsyncStateView({
    super.key,
    required this.state,
    required this.builder,
    this.loadingLabel = 'Loading from GreenLink...',
    this.emptyTitle = 'No records available',
    this.emptyMessage = 'There are no items to display yet.',
    this.onRetry,
    this.onSwitchToDemo,
  });

  @override
  Widget build(BuildContext context) {
    switch (state.status) {
      case AsyncLoadStatus.idle:
      case AsyncLoadStatus.loading:
        return GlLoadingIndicator(label: loadingLabel);
      case AsyncLoadStatus.empty:
        return GlEmptyState(
          title: emptyTitle,
          message: emptyMessage,
          actionLabel: onRetry != null ? 'Refresh' : null,
          onAction: onRetry,
        );
      case AsyncLoadStatus.error:
        final AppError err = state.error ?? AppError.network();
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            GlErrorState(
              title: err.title,
              message: err.message,
              onRetry: err.isRetryable ? onRetry : null,
            ),
            if (onSwitchToDemo != null) ...[
              const SizedBox(height: AppTokens.spaceSm),
              Align(
                alignment: Alignment.centerLeft,
                child: GlButton(
                  label: 'Switch to Demo Mode',
                  variant: GlButtonVariant.outline,
                  onPressed: onSwitchToDemo,
                ),
              ),
            ],
          ],
        );
      case AsyncLoadStatus.loaded:
        return builder(context, state.data as T);
    }
  }
}

