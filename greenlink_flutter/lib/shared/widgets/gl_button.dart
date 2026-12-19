import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../theme/app_typography.dart';

enum GlButtonVariant {
  primary,
  secondary,
  outline,
  ghost,
}

/// Editorial Brutalism button with crisp border, hard-offset shadow, and
/// tactile hover/press micro-interaction.
class GlButton extends StatefulWidget {
  final String label;
  final VoidCallback? onPressed;
  final GlButtonVariant variant;
  final IconData? icon;
  final bool iconTrailing;
  final bool isLoading;
  final bool fullWidth;
  final EdgeInsetsGeometry? padding;

  const GlButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = GlButtonVariant.primary,
    this.icon,
    this.iconTrailing = true,
    this.isLoading = false,
    this.fullWidth = false,
    this.padding,
  });

  @override
  State<GlButton> createState() => _GlButtonState();
}

class _GlButtonState extends State<GlButton> {
  bool _hovered = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final enabled = widget.onPressed != null && !widget.isLoading;

    final (bg, fg, borderColor, hasShadow) = switch (widget.variant) {
      GlButtonVariant.primary => (
          AppColors.vermilion,
          AppColors.white,
          AppColors.charcoal,
          true,
        ),
      GlButtonVariant.secondary => (
          AppColors.charcoal,
          AppColors.ivory,
          AppColors.charcoal,
          true,
        ),
      GlButtonVariant.outline => (
          AppColors.white,
          AppColors.charcoal,
          AppColors.charcoal,
          true,
        ),
      GlButtonVariant.ghost => (
          Colors.transparent,
          AppColors.charcoal,
          Colors.transparent,
          false,
        ),
    };

    final effectiveBg = enabled
        ? (_hovered && widget.variant == GlButtonVariant.primary
            ? AppColors.vermilionHover
            : bg)
        : bg.withValues(alpha: 0.55);

    final offset = !enabled || !hasShadow
        ? Offset.zero
        : _pressed
            ? const Offset(2, 2)
            : _hovered
                ? const Offset(-1, -1)
                : Offset.zero;

    final shadowOffset = _pressed
        ? const Offset(1, 1)
        : _hovered
            ? const Offset(4, 4)
            : const Offset(3, 3);

    Widget content = Row(
      mainAxisSize: widget.fullWidth ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (widget.isLoading) ...[
          SizedBox(
            width: 16,
            height: 16,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(fg),
            ),
          ),
          const SizedBox(width: 10),
        ] else if (widget.icon != null && !widget.iconTrailing) ...[
          Icon(widget.icon, size: 18, color: fg),
          const SizedBox(width: 8),
        ],
        Flexible(
          child: Text(
            widget.label,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.label(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: fg,
            ),
          ),
        ),
        if (!widget.isLoading && widget.icon != null && widget.iconTrailing) ...[
          const SizedBox(width: 8),
          Icon(widget.icon, size: 18, color: fg),
        ],
      ],
    );

    return MouseRegion(
      cursor: enabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() {
        _hovered = false;
        _pressed = false;
      }),
      child: GestureDetector(
        onTapDown: enabled ? (_) => setState(() => _pressed = true) : null,
        onTapUp: enabled ? (_) => setState(() => _pressed = false) : null,
        onTapCancel: enabled ? () => setState(() => _pressed = false) : null,
        onTap: enabled ? widget.onPressed : null,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 120),
          curve: Curves.easeOut,
          transform: Matrix4.translationValues(offset.dx, offset.dy, 0),
          width: widget.fullWidth ? double.infinity : null,
          padding: widget.padding ??
              const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
          decoration: BoxDecoration(
            color: effectiveBg,
            borderRadius: BorderRadius.circular(AppTokens.radiusSm),
            border: widget.variant == GlButtonVariant.ghost
                ? null
                : Border.all(
                    color: borderColor,
                    width: AppTokens.borderStandard,
                  ),
            boxShadow: hasShadow && enabled
                ? [
                    BoxShadow(
                      color: AppColors.charcoal,
                      offset: shadowOffset,
                      blurRadius: 0,
                    ),
                  ]
                : null,
          ),
          child: content,
        ),
      ),
    );
  }
}

