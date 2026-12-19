import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';

/// Editorial bordered card with optional hard shadow and interactive hover state.
class GlCard extends StatefulWidget {
  final Widget child;
  final Color backgroundColor;
  final Color borderColor;
  final double borderWidth;
  final EdgeInsetsGeometry padding;
  final bool elevated;
  final VoidCallback? onTap;
  final double borderRadius;

  const GlCard({
    super.key,
    required this.child,
    this.backgroundColor = AppColors.white,
    this.borderColor = AppColors.charcoal,
    this.borderWidth = AppTokens.borderStandard,
    this.padding = const EdgeInsets.all(AppTokens.spaceLg),
    this.elevated = true,
    this.onTap,
    this.borderRadius = AppTokens.radiusMd,
  });

  @override
  State<GlCard> createState() => _GlCardState();
}

class _GlCardState extends State<GlCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final interactive = widget.onTap != null;
    final offset = interactive && _hovered
        ? const Offset(-2, -2)
        : Offset.zero;

    Widget card = AnimatedContainer(
      duration: const Duration(milliseconds: 140),
      curve: Curves.easeOut,
      transform: Matrix4.translationValues(offset.dx, offset.dy, 0),
      padding: widget.padding,
      decoration: BoxDecoration(
        color: widget.backgroundColor,
        borderRadius: BorderRadius.circular(widget.borderRadius),
        border: Border.all(
          color: widget.borderColor,
          width: widget.borderWidth,
        ),
        boxShadow: widget.elevated
            ? (interactive && _hovered
                ? AppTokens.hardShadowMd
                : AppTokens.hardShadowSm)
            : null,
      ),
      child: widget.child,
    );

    if (!interactive) return card;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: card,
      ),
    );
  }
}

