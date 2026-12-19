import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_routes.dart';
import '../../../core/utils/responsive.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../../collections/services/collections_controller.dart';
import '../../marketplace/services/marketplace_controller.dart';
import '../../recovery/services/recovery_controller.dart';
import '../services/admin_intelligence_controller.dart';

class MaterialPassportPage extends StatelessWidget {
  final String batchId;

  const MaterialPassportPage({
    super.key,
    required this.batchId,
  });

  @override
  Widget build(BuildContext context) {
    final pad = Responsive.value<double>(
      context,
      mobile: AppTokens.spaceMd,
      tablet: AppTokens.spaceLg,
      desktop: AppTokens.spaceXl,
    );

    return SingleChildScrollView(
      key: const Key('material_passport_page'),
      child: ResponsiveContainer(
        padding: EdgeInsets.all(pad),
        child: ListenableBuilder(
          listenable: Listenable.merge([
            adminIntelligenceController,
            marketplaceController,
            collectionsController,
            recoveryController,
          ]),
          builder: (context, _) {
            final batch = adminIntelligenceController.findBatchById(batchId);
            if (batch == null) {
              return Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppTokens.spaceLg),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  border: Border.all(color: AppColors.charcoal, width: 1.5),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Batch Not Found: $batchId',
                      style: AppTypography.subheading(fontSize: 22),
                    ),
                    const SizedBox(height: 12),
                    GlButton(
                      label: 'Back to Registry',
                      onPressed: () => context.go(AppRoutes.adminRegistry),
                    ),
                  ],
                ),
              );
            }

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextButton.icon(
                  onPressed: () => context.go(AppRoutes.adminRegistry),
                  icon: const Icon(Icons.arrow_back, size: 18),
                  label: const Text('Back to Material Registry'),
                ),
                const SizedBox(height: AppTokens.spaceSm),

                // Passport Header
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(AppTokens.spaceLg),
                  decoration: BoxDecoration(
                    color: AppColors.charcoal,
                    border: Border.all(color: AppColors.charcoal, width: 1.5),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 8,
                        runSpacing: 6,
                        children: [
                          GlStatusBadge(
                            label: batch.batchId,
                            tone: GlBadgeTone.mustard,
                          ),
                          GlStatusBadge(
                            label: batch.materialType,
                            tone: GlBadgeTone.ivory,
                          ),
                          GlStatusBadge(
                            label: batch.currentStage.label,
                            tone: GlBadgeTone.blush,
                          ),
                        ],
                      ),
                      const SizedBox(height: AppTokens.spaceSm),
                      Text(
                        batch.materialName,
                        style: AppTypography.heading(
                          fontSize: Responsive.isMobile(context) ? 24 : 30,
                          color: AppColors.white,
                        ),
                      ),
                      const SizedBox(height: AppTokens.spaceMd),
                      Wrap(
                        spacing: 24,
                        runSpacing: 12,
                        children: [
                          _PassportHeaderStat(
                            'Original Quantity',
                            '${batch.originalQuantity.toStringAsFixed(0)} ${batch.unit}',
                          ),
                          _PassportHeaderStat(
                            'Current Quantity',
                            batch.currentQuantity != null
                                ? '${batch.currentQuantity!.toStringAsFixed(0)} ${batch.unit}'
                                : 'Unavailable',
                          ),
                          _PassportHeaderStat(
                            'Current Custodian',
                            batch.currentCustodian ?? 'Not recorded',
                          ),
                          _PassportHeaderStat(
                            'Current Stage',
                            batch.currentStage.label,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppTokens.spaceXl),

                Text(
                  'MATERIAL PASSPORT CUSTODY TIMELINE',
                  style: AppTypography.eyebrow(color: AppColors.vermilion),
                ),
                const SizedBox(height: 6),
                Text(
                  'Only verified events present in system records are marked recorded. Unrecorded stages are explicitly shown.',
                  style: AppTypography.body(color: AppColors.charcoalMuted),
                ),
                const SizedBox(height: AppTokens.spaceMd),

                for (final event in batch.passportEvents)
                  Container(
                    key: Key('passport_stage_${event.stage.name}'),
                    width: double.infinity,
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.all(AppTokens.spaceMd),
                    decoration: BoxDecoration(
                      color: event.isRecorded
                          ? AppColors.white
                          : AppColors.ivorySubtle,
                      border: Border.all(
                        color: event.isRecorded
                            ? AppColors.charcoal
                            : AppColors.borderSubtle,
                        width: event.isRecorded ? 1.5 : 1,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Wrap(
                          spacing: 8,
                          runSpacing: 6,
                          alignment: WrapAlignment.spaceBetween,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            Text(
                              event.stage.label,
                              style: AppTypography.subheading(fontSize: 17),
                            ),
                            GlStatusBadge(
                              label: event.verificationStatus,
                              tone: event.isRecorded
                                  ? GlBadgeTone.mustard
                                  : GlBadgeTone.ivory,
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        if (!event.isRecorded)
                          Text(
                            'No event recorded.',
                            style: AppTypography.body(
                              color: AppColors.charcoalMuted,
                            ).copyWith(fontSize: 13.5),
                          )
                        else ...[
                          if (event.organisationName != null)
                            Text(
                              'Organisation: ${event.organisationName}'
                              '${event.responsiblePerson != null ? ' • Responsible: ${event.responsiblePerson}' : ''}',
                              style: AppTypography.label(fontSize: 13.5),
                            ),
                          if (event.quantityChange != null)
                            Text(
                              'Quantity: ${event.quantityChange}',
                              style: AppTypography.body(
                                color: AppColors.charcoal,
                              ).copyWith(fontSize: 13.5),
                            ),
                          if (event.timestamp != null)
                            Text(
                              'Recorded: ${event.timestamp!.day}/${event.timestamp!.month}/${event.timestamp!.year}',
                              style: AppTypography.body(
                                color: AppColors.charcoalMuted,
                              ).copyWith(fontSize: 12.5),
                            ),
                          if (event.detailNote != null)
                            Text(
                              event.detailNote!,
                              style: AppTypography.body(
                                color: AppColors.charcoalMuted,
                              ).copyWith(fontSize: 13),
                            ),
                        ],
                      ],
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _PassportHeaderStat extends StatelessWidget {
  final String label;
  final String value;

  const _PassportHeaderStat(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: AppTypography.eyebrow(color: AppColors.mustard)
              .copyWith(fontSize: 11),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: AppTypography.label(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: AppColors.white,
          ),
        ),
      ],
    );
  }
}

