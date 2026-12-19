import 'package:flutter/material.dart';

import '../../../core/utils/responsive.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../models/repair_models.dart';
import '../services/repairs_controller.dart';
import '../widgets/repair_request_dialog.dart';

class HouseholdRepairsPage extends StatelessWidget {
  const HouseholdRepairsPage({super.key});

  GlBadgeTone _toneFor(RepairRequestStatus status) {
    return switch (status) {
      RepairRequestStatus.submitted ||
      RepairRequestStatus.awaitingAssignment =>
        GlBadgeTone.ivory,
      RepairRequestStatus.repairPartnerAssigned ||
      RepairRequestStatus.inspectionRequired =>
        GlBadgeTone.mustard,
      RepairRequestStatus.quotationProvided => GlBadgeTone.vermilion,
      RepairRequestStatus.approvedByCustomer ||
      RepairRequestStatus.repairInProgress =>
        GlBadgeTone.blush,
      RepairRequestStatus.repairCompleted ||
      RepairRequestStatus.returnedToCustomer =>
        GlBadgeTone.charcoal,
      RepairRequestStatus.cancelled => GlBadgeTone.rose,
    };
  }

  Future<void> _openCreateDialog(BuildContext context) async {
    final createdId = await RepairRequestDialog.show(context);
    if (createdId != null && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Repair request $createdId submitted (Demo).'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final pad = Responsive.value<double>(
      context,
      mobile: AppTokens.spaceMd,
      tablet: AppTokens.spaceLg,
      desktop: AppTokens.spaceXl,
    );

    return SingleChildScrollView(
      key: const Key('household_repairs_page'),
      child: ResponsiveContainer(
        padding: EdgeInsets.all(pad),
        child: ListenableBuilder(
          listenable: repairsController,
          builder: (context, _) {
            final requests = repairsController.requests;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: AppTokens.spaceMd,
                  runSpacing: AppTokens.spaceMd,
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.end,
                  children: [
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 640),
                      child: const GlSectionHeader(
                        eyebrow: 'Household Repair Service • Demo',
                        badgeTone: GlBadgeTone.mustard,
                        title: 'Repair Requests & Quotations',
                        subtitle:
                            'Submit repair requests, review diagnostic quotations, and track your item until safe return.',
                      ),
                    ),
                    GlButton(
                      key: const Key('repairs_new_request_btn'),
                      label: 'Request Repair Service',
                      icon: Icons.build_circle_outlined,
                      onPressed: () => _openCreateDialog(context),
                    ),
                  ],
                ),
                const SizedBox(height: AppTokens.spaceLg),
                for (final req in requests) ...[
                  _RepairRequestCard(
                    request: req,
                    badgeTone: _toneFor(req.status),
                    onAcceptQuote: () => repairsController.respondToQuotation(
                      requestId: req.id,
                      accept: true,
                    ),
                    onRejectQuote: () => repairsController.respondToQuotation(
                      requestId: req.id,
                      accept: false,
                    ),
                  ),
                  const SizedBox(height: AppTokens.spaceMd),
                ],
              ],
            );
          },
        ),
      ),
    );
  }
}

class _RepairRequestCard extends StatelessWidget {
  final RepairRequest request;
  final GlBadgeTone badgeTone;
  final VoidCallback onAcceptQuote;
  final VoidCallback onRejectQuote;

  const _RepairRequestCard({
    required this.request,
    required this.badgeTone,
    required this.onAcceptQuote,
    required this.onRejectQuote,
  });

  @override
  Widget build(BuildContext context) {
    final quote = request.quotation;

    return GlCard(
      key: Key('repair_card_${request.id}'),
      backgroundColor: AppColors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 6,
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: [
                  Text(
                    request.id,
                    style: AppTypography.eyebrow(color: AppColors.vermilion),
                  ),
                  GlStatusBadge(
                    label: request.itemCategory.label,
                    tone: GlBadgeTone.ivory,
                  ),
                  GlStatusBadge(
                    label: request.status.label,
                    tone: badgeTone,
                  ),
                ],
              ),
              Text(
                '${request.preferredServiceDate.day}/${request.preferredServiceDate.month}/${request.preferredServiceDate.year}',
                style: AppTypography.label(
                  fontSize: 13,
                  color: AppColors.charcoalMuted,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppTokens.spaceSm),
          Text(
            request.itemName,
            style: AppTypography.subheading(fontSize: 20),
          ),
          const SizedBox(height: 4),
          Text(
            'Issue: ${request.problemNeeded}',
            style: AppTypography.body(color: AppColors.charcoal),
          ),
          if (request.description.trim().isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              request.description,
              style: AppTypography.body(color: AppColors.charcoalMuted)
                  .copyWith(fontSize: 13.5),
            ),
          ],
          const SizedBox(height: 6),
          Text(
            'Address: ${request.serviceAddress} • Contact: ${request.contactDetails}',
            style: AppTypography.body(color: AppColors.charcoalMuted)
                .copyWith(fontSize: 13),
          ),
          if (request.assignedRepairOrgName != null) ...[
            const SizedBox(height: 6),
            Text(
              'Assigned Repair Partner: ${request.assignedRepairOrgName}',
              style: AppTypography.label(
                fontSize: 13.5,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
          if (request.photo != null) ...[
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(AppTokens.radiusSm),
              child: Image.memory(
                request.photo!.bytes,
                height: 110,
                width: 180,
                fit: BoxFit.cover,
              ),
            ),
          ],
          if (quote != null) ...[
            const SizedBox(height: AppTokens.spaceMd),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.ivory,
                borderRadius: BorderRadius.circular(AppTokens.radiusSm),
                border: Border.all(color: AppColors.charcoal),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    alignment: WrapAlignment.spaceBetween,
                    children: [
                      Text(
                        'Repair Quotation: ₹${quote.amountInr}',
                        style: AppTypography.subheading(fontSize: 18),
                      ),
                      GlStatusBadge(
                        label: '${quote.estimatedDays} day(s)',
                        tone: GlBadgeTone.mustard,
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    quote.summary,
                    style: AppTypography.body(color: AppColors.charcoalMuted)
                        .copyWith(fontSize: 13.5),
                  ),
                  if (request.status == RepairRequestStatus.quotationProvided &&
                      quote.accepted == null) ...[
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        GlButton(
                          key: Key('repair_accept_quote_${request.id}'),
                          label: 'Accept Quotation',
                          onPressed: onAcceptQuote,
                        ),
                        GlButton(
                          key: Key('repair_reject_quote_${request.id}'),
                          label: 'Reject Quotation',
                          variant: GlButtonVariant.outline,
                          onPressed: onRejectQuote,
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
