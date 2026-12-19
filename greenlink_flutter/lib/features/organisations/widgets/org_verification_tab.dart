import 'package:flutter/material.dart';

import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../data/organisation_demo_data.dart';
import '../models/organisation_models.dart';

class OrgVerificationTab extends StatelessWidget {
  final VerificationStatus status;
  final ValueChanged<VerificationStatus> onDemoStatusChanged;

  const OrgVerificationTab({
    super.key,
    required this.status,
    required this.onDemoStatusChanged,
  });

  double _progressFor(VerificationStatus status) {
    return switch (status) {
      VerificationStatus.notSubmitted => 0.25,
      VerificationStatus.underReview => 0.75,
      VerificationStatus.actionRequired => 0.60,
      VerificationStatus.verified => 1.0,
    };
  }

  GlBadgeTone _toneFor(VerificationStatus status) {
    return switch (status) {
      VerificationStatus.notSubmitted => GlBadgeTone.ivory,
      VerificationStatus.underReview => GlBadgeTone.blush,
      VerificationStatus.actionRequired => GlBadgeTone.vermilion,
      VerificationStatus.verified => GlBadgeTone.mustard,
    };
  }

  String _pendingNoteFor(VerificationStatus status) {
    return switch (status) {
      VerificationStatus.notSubmitted =>
        'Pending requirements: Upload GST/incorporation proof and handling authorization.',
      VerificationStatus.underReview =>
        'Pending requirements: Compliance team is reviewing facility authorization documents.',
      VerificationStatus.actionRequired =>
        'Pending requirements: Re-upload E-Waste / Hazardous Handling Authorization with current validity.',
      VerificationStatus.verified =>
        'All demonstration verification checkpoints are marked complete (not a live KYB verification).',
    };
  }

  @override
  Widget build(BuildContext context) {
    final docs = OrganisationDemoData.documentsFor(status);
    final progress = _progressFor(status);

    return GlCard(
      backgroundColor: AppColors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: AppTokens.spaceMd,
            runSpacing: AppTokens.spaceSm,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Verification & Compliance',
                    style: AppTypography.subheading(fontSize: 22),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Demonstration verification workflow — no live KYB audit is performed.',
                    style: AppTypography.body(color: AppColors.charcoalMuted)
                        .copyWith(fontSize: 13),
                  ),
                ],
              ),
              GlStatusBadge(
                label: status.label,
                tone: _toneFor(status),
              ),
            ],
          ),
          const SizedBox(height: AppTokens.spaceLg),
          Text(
            'VERIFICATION PROGRESS (${(progress * 100).round()}%)',
            style: AppTypography.eyebrow(color: AppColors.charcoalMuted)
                .copyWith(fontSize: 10),
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 10,
              backgroundColor: AppColors.ivory,
              valueColor: const AlwaysStoppedAnimation<Color>(
                AppColors.vermilion,
              ),
            ),
          ),
          const SizedBox(height: AppTokens.spaceMd),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.ivory,
              borderRadius: BorderRadius.circular(AppTokens.radiusSm),
              border: Border.all(color: AppColors.charcoal, width: 1),
            ),
            child: Text(
              _pendingNoteFor(status),
              style: AppTypography.body(color: AppColors.charcoal)
                  .copyWith(fontSize: 13),
            ),
          ),
          const SizedBox(height: AppTokens.spaceLg),
          Text(
            'DOCUMENT SUBMISSION STATUS',
            style: AppTypography.eyebrow(color: AppColors.charcoalMuted)
                .copyWith(fontSize: 10),
          ),
          const SizedBox(height: AppTokens.spaceSm),
          for (int i = 0; i < docs.length; i++) ...[
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Row(
                children: [
                  Icon(
                    docs[i].isCompleted
                        ? Icons.check_circle_outline
                        : Icons.pending_outlined,
                    size: 18,
                    color: docs[i].isCompleted
                        ? AppColors.success
                        : AppColors.vermilion,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      docs[i].title,
                      style: AppTypography.label(fontSize: 14),
                    ),
                  ),
                  const SizedBox(width: 8),
                  GlStatusBadge(
                    label: docs[i].statusLabel,
                    tone: docs[i].isCompleted
                        ? GlBadgeTone.ivory
                        : GlBadgeTone.mustard,
                  ),
                ],
              ),
            ),
            if (i < docs.length - 1)
              const Divider(color: AppColors.borderSubtle),
          ],
          const SizedBox(height: AppTokens.spaceLg),
          Text(
            'PREVIEW VERIFICATION STATES (DEMO)',
            style: AppTypography.eyebrow(color: AppColors.charcoalMuted)
                .copyWith(fontSize: 10),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final s in VerificationStatus.values)
                ChoiceChip(
                  key: Key('verify_state_${s.name}'),
                  label: Text(s.label),
                  selected: s == status,
                  selectedColor: AppColors.charcoal,
                  backgroundColor: AppColors.ivory,
                  labelStyle: AppTypography.label(
                    fontSize: 12,
                    color: s == status ? AppColors.white : AppColors.charcoal,
                  ),
                  side: const BorderSide(color: AppColors.charcoal),
                  onSelected: (_) => onDemoStatusChanged(s),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

