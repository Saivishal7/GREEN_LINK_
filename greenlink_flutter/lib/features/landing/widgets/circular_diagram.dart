import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';

/// Editorial circular-economy transformation visual showing material flow from
/// raw discarded streams through recovery into secondary industrial supply.
class CircularTransformDiagram extends StatelessWidget {
  const CircularTransformDiagram({super.key});

  @override
  Widget build(BuildContext context) {
    return GlCard(
      backgroundColor: AppColors.white,
      padding: const EdgeInsets.all(AppTokens.spaceLg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Flexible(
                child: GlStatusBadge(
                  label: 'Circular Material Loop',
                  tone: GlBadgeTone.mustard,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '05 STREAMS',
                style: AppTypography.eyebrow(color: AppColors.charcoalMuted),
              ),
            ],
          ),
          const SizedBox(height: AppTokens.spaceLg),
          AspectRatio(
            aspectRatio: 1.15,
            child: CustomPaint(
              painter: _CircularLoopPainter(),
              child: const _DiagramLabelsOverlay(),
            ),
          ),
          const SizedBox(height: AppTokens.spaceMd),
          const Divider(color: AppColors.borderSubtle),
          const SizedBox(height: AppTokens.spaceMd),
          Row(
            children: [
              Expanded(
                child: _MetricTile(
                  value: '5',
                  label: 'Material Streams',
                  accent: AppColors.vermilion,
                ),
              ),
              Container(
                width: 1,
                height: 36,
                color: AppColors.borderSubtle,
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(left: AppTokens.spaceMd),
                  child: _MetricTile(
                    value: '8',
                    label: 'Partner Roles',
                    accent: AppColors.rose,
                  ),
                ),
              ),
              Container(
                width: 1,
                height: 36,
                color: AppColors.borderSubtle,
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(left: AppTokens.spaceMd),
                  child: _MetricTile(
                    value: '100%',
                    label: 'Traceable Chain',
                    accent: AppColors.mustard,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MetricTile extends StatelessWidget {
  final String value;
  final String label;
  final Color accent;

  const _MetricTile({
    required this.value,
    required this.label,
    required this.accent,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: accent,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.charcoal, width: 1),
              ),
            ),
            const SizedBox(width: 6),
            Flexible(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  value,
                  style: AppTypography.metric(fontSize: 26),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: AppTypography.body(color: AppColors.charcoalMuted)
              .copyWith(fontSize: 12),
        ),
      ],
    );
  }
}

class _DiagramLabelsOverlay extends StatelessWidget {
  const _DiagramLabelsOverlay();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        final h = constraints.maxHeight;
        final compact = w < 300;

        return Stack(
          children: [
            // Center core hub
            Center(
              child: Container(
                width: compact ? 88 : 112,
                height: compact ? 88 : 112,
                decoration: BoxDecoration(
                  color: AppColors.charcoal,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColors.charcoal,
                    width: AppTokens.borderThick,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'GREENLINK',
                      style: AppTypography.eyebrow(color: AppColors.mustard)
                          .copyWith(fontSize: compact ? 9 : 10),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'OS',
                      style: AppTypography.subheading(
                        fontSize: compact ? 18 : 22,
                        color: AppColors.ivory,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Top node: Intake
            Positioned(
              top: 4,
              left: w * 0.5 - (compact ? 56 : 70),
              child: _NodePill(
                label: '01 INTAKE',
                color: AppColors.vermilion,
                textColor: AppColors.white,
                width: compact ? 112 : 140,
              ),
            ),
            // Right node: Segregate
            Positioned(
              right: 0,
              top: h * 0.5 - 18,
              child: _NodePill(
                label: '02 SORT',
                color: AppColors.mustard,
                textColor: AppColors.charcoal,
                width: compact ? 84 : 104,
              ),
            ),
            // Bottom node: Recover & Repair
            Positioned(
              bottom: 4,
              left: w * 0.5 - (compact ? 64 : 80),
              child: _NodePill(
                label: '03 RECOVER',
                color: AppColors.rose,
                textColor: AppColors.white,
                width: compact ? 128 : 160,
              ),
            ),
            // Left node: Marketplace
            Positioned(
              left: 0,
              top: h * 0.5 - 18,
              child: _NodePill(
                label: '04 SUPPLY',
                color: AppColors.blush,
                textColor: AppColors.charcoal,
                width: compact ? 90 : 110,
              ),
            ),
          ],
        );
      },
    );
  }
}

class _NodePill extends StatelessWidget {
  final String label;
  final Color color;
  final Color textColor;
  final double width;

  const _NodePill({
    required this.label,
    required this.color,
    required this.textColor,
    required this.width,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(AppTokens.radiusSm),
        border: Border.all(
          color: AppColors.charcoal,
          width: AppTokens.borderStandard,
        ),
        boxShadow: AppTokens.hardShadowSm,
      ),
      child: Center(
        child: Text(
          label,
          style: AppTypography.eyebrow(color: textColor).copyWith(fontSize: 12.5),
        ),
      ),
    );
  }
}

class _CircularLoopPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) * 0.36;

    // Subtle ivory backdrop disc
    final bgPaint = Paint()
      ..color = AppColors.ivory
      ..style = PaintingStyle.fill;
    canvas.drawCircle(center, radius, bgPaint);

    // Outer structural ring
    final ringPaint = Paint()
      ..color = AppColors.charcoal
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;
    canvas.drawCircle(center, radius, ringPaint);

    // Dashed inner orbit
    final innerRadius = radius * 0.72;
    final dashPaint = Paint()
      ..color = AppColors.charcoalMuted.withValues(alpha: 0.45)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    const dashCount = 28;
    const sweep = (2 * math.pi) / dashCount;
    for (int i = 0; i < dashCount; i += 2) {
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: innerRadius),
        i * sweep,
        sweep * 0.9,
        false,
        dashPaint,
      );
    }

    // Colored directional arc segments
    final arcColors = [
      AppColors.vermilion,
      AppColors.mustard,
      AppColors.rose,
      AppColors.blush,
    ];
    for (int i = 0; i < 4; i++) {
      final startAngle = -math.pi / 2 + (i * math.pi / 2) + 0.18;
      final arcPaint = Paint()
        ..color = arcColors[i]
        ..style = PaintingStyle.stroke
        ..strokeWidth = 6.0
        ..strokeCap = StrokeCap.round;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        (math.pi / 2) - 0.36,
        false,
        arcPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

