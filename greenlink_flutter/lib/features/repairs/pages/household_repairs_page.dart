import 'package:flutter/material.dart';

import '../../../core/utils/responsive.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../../demo/demo_session_controller.dart';
import '../../demo/models/demo_persona.dart';
import '../models/repair_models.dart';
import '../services/repairs_controller.dart';
import '../widgets/repair_request_dialog.dart';

/// Shared Repair Services page (/repairs).
///
/// Adapts between Household customer tracking and Repair/Refurbishment Partner
/// incoming request management using the same [repairsController] source.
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

  Future<void> _openQuotationDialog(
    BuildContext context,
    RepairRequest req,
    DemoOrganisationContext org,
  ) async {
    final result = await showDialog<({int amount, int days, String summary})>(
      context: context,
      builder: (_) => const _ProvideQuotationDialog(),
    );
    if (result == null) return;

    repairsController.provideQuotation(
      requestId: req.id,
      org: org,
      amountInr: result.amount,
      summary: result.summary,
      estimatedDays: result.days,
    );
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Quotation ₹${result.amount} sent for ${req.itemName}.',
        ),
      ),
    );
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
          listenable: Listenable.merge([
            demoSessionController,
            repairsController,
          ]),
          builder: (context, _) {
            final perspective = demoSessionController.activePerspective;
            final org = demoSessionController.activeOrganisation;
            final isHousehold =
                perspective == DemoStakeholderPerspective.household;
            final isPartner =
                !isHousehold && repairsController.canHandleRepairs(org);

            if (isPartner) {
              final incoming = repairsController.availableRequestsForPartner();
              final assigned =
                  repairsController.assignedRequestsForPartner(org.id);

              return Column(
                key: const Key('partner_repairs_view'),
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 680),
                    child: GlSectionHeader(
                      eyebrow: 'Repair & Refurbishment Partner • ${org.name}',
                      badgeTone: GlBadgeTone.mustard,
                      title: 'Incoming Repair Requests & Active Jobs',
                      subtitle:
                          'Review household repair requests awaiting assignment, accept jobs for your organisation, and manage quotations and repair progress.',
                    ),
                  ),
                  const SizedBox(height: AppTokens.spaceLg),
                  Text(
                    'INCOMING AVAILABLE REQUESTS (${incoming.length})',
                    style: AppTypography.eyebrow(color: AppColors.vermilion),
                  ),
                  const SizedBox(height: AppTokens.spaceSm),
                  if (incoming.isEmpty)
                    GlCard(
                      backgroundColor: AppColors.white,
                      child: Text(
                        'No unassigned repair requests right now.',
                        style:
                            AppTypography.body(color: AppColors.charcoalMuted),
                      ),
                    )
                  else
                    for (final req in incoming) ...[
                      _RepairRequestCard(
                        request: req,
                        badgeTone: _toneFor(req.status),
                        isPartnerView: true,
                        onAcceptPartnerRequest: () =>
                            repairsController.acceptRequestByPartner(
                          requestId: req.id,
                          org: org,
                        ),
                      ),
                      const SizedBox(height: AppTokens.spaceMd),
                    ],
                  const SizedBox(height: AppTokens.spaceLg),
                  Text(
                    'ASSIGNED TO ${org.name.toUpperCase()} (${assigned.length})',
                    style: AppTypography.eyebrow(color: AppColors.charcoalMuted),
                  ),
                  const SizedBox(height: AppTokens.spaceSm),
                  if (assigned.isEmpty)
                    GlCard(
                      backgroundColor: AppColors.white,
                      child: Text(
                        'No repair requests assigned to your organisation yet.',
                        style:
                            AppTypography.body(color: AppColors.charcoalMuted),
                      ),
                    )
                  else
                    for (final req in assigned) ...[
                      _RepairRequestCard(
                        request: req,
                        badgeTone: _toneFor(req.status),
                        isPartnerView: true,
                        onRequestInspection: () =>
                            repairsController.advancePartnerRepairStatus(
                          requestId: req.id,
                          org: org,
                          nextStatus: RepairRequestStatus.inspectionRequired,
                        ),
                        onProvideQuotation: () =>
                            _openQuotationDialog(context, req, org),
                        onStartRepair: () =>
                            repairsController.advancePartnerRepairStatus(
                          requestId: req.id,
                          org: org,
                          nextStatus: RepairRequestStatus.repairInProgress,
                        ),
                        onCompleteRepair: () =>
                            repairsController.advancePartnerRepairStatus(
                          requestId: req.id,
                          org: org,
                          nextStatus: RepairRequestStatus.repairCompleted,
                        ),
                        onReturnToCustomer: () =>
                            repairsController.advancePartnerRepairStatus(
                          requestId: req.id,
                          org: org,
                          nextStatus: RepairRequestStatus.returnedToCustomer,
                        ),
                      ),
                      const SizedBox(height: AppTokens.spaceMd),
                    ],
                ],
              );
            }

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
  final bool isPartnerView;
  final VoidCallback? onAcceptQuote;
  final VoidCallback? onRejectQuote;
  final VoidCallback? onAcceptPartnerRequest;
  final VoidCallback? onRequestInspection;
  final VoidCallback? onProvideQuotation;
  final VoidCallback? onStartRepair;
  final VoidCallback? onCompleteRepair;
  final VoidCallback? onReturnToCustomer;

  const _RepairRequestCard({
    required this.request,
    required this.badgeTone,
    this.isPartnerView = false,
    this.onAcceptQuote,
    this.onRejectQuote,
    this.onAcceptPartnerRequest,
    this.onRequestInspection,
    this.onProvideQuotation,
    this.onStartRepair,
    this.onCompleteRepair,
    this.onReturnToCustomer,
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
                  if (!isPartnerView &&
                      request.status == RepairRequestStatus.quotationProvided &&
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
          if (isPartnerView) ...[
            const SizedBox(height: AppTokens.spaceMd),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                if (request.assignedRepairOrgId == null &&
                    onAcceptPartnerRequest != null)
                  GlButton(
                    key: Key('partner_accept_repair_${request.id}'),
                    label: 'Accept Request',
                    onPressed: onAcceptPartnerRequest,
                  ),
                if (request.status ==
                        RepairRequestStatus.repairPartnerAssigned &&
                    onRequestInspection != null)
                  GlButton(
                    label: 'Request Inspection',
                    variant: GlButtonVariant.outline,
                    onPressed: onRequestInspection,
                  ),
                if ((request.status ==
                            RepairRequestStatus.repairPartnerAssigned ||
                        request.status ==
                            RepairRequestStatus.inspectionRequired) &&
                    onProvideQuotation != null)
                  GlButton(
                    key: Key('partner_quote_repair_${request.id}'),
                    label: 'Provide Quotation',
                    onPressed: onProvideQuotation,
                  ),
                if (request.status == RepairRequestStatus.approvedByCustomer &&
                    onStartRepair != null)
                  GlButton(
                    label: 'Start Repair',
                    onPressed: onStartRepair,
                  ),
                if (request.status == RepairRequestStatus.repairInProgress &&
                    onCompleteRepair != null)
                  GlButton(
                    label: 'Mark Repair Completed',
                    onPressed: onCompleteRepair,
                  ),
                if (request.status == RepairRequestStatus.repairCompleted &&
                    onReturnToCustomer != null)
                  GlButton(
                    label: 'Mark Returned to Customer',
                    variant: GlButtonVariant.secondary,
                    onPressed: onReturnToCustomer,
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _ProvideQuotationDialog extends StatefulWidget {
  const _ProvideQuotationDialog();

  @override
  State<_ProvideQuotationDialog> createState() =>
      _ProvideQuotationDialogState();
}

class _ProvideQuotationDialogState extends State<_ProvideQuotationDialog> {
  final _formKey = GlobalKey<FormState>();
  final _amountCtrl = TextEditingController(text: '850');
  final _daysCtrl = TextEditingController(text: '2');
  final _summaryCtrl = TextEditingController();

  @override
  void dispose() {
    _amountCtrl.dispose();
    _daysCtrl.dispose();
    _summaryCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      key: const Key('partner_quote_dialog'),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 440),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppTokens.spaceLg),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Provide Repair Quotation',
                  style: AppTypography.subheading(fontSize: 20),
                ),
                const SizedBox(height: AppTokens.spaceMd),
                GlTextField(
                  key: const Key('partner_quote_amount_field'),
                  controller: _amountCtrl,
                  label: 'Quotation Amount (₹)',
                  keyboardType: TextInputType.number,
                  validator: (v) {
                    final p = int.tryParse((v ?? '').trim());
                    if (p == null || p <= 0) return 'Enter amount > 0';
                    return null;
                  },
                ),
                const SizedBox(height: AppTokens.spaceMd),
                GlTextField(
                  key: const Key('partner_quote_days_field'),
                  controller: _daysCtrl,
                  label: 'Estimated Days',
                  keyboardType: TextInputType.number,
                  validator: (v) {
                    final p = int.tryParse((v ?? '').trim());
                    if (p == null || p <= 0) return 'Enter days > 0';
                    return null;
                  },
                ),
                const SizedBox(height: AppTokens.spaceMd),
                GlTextField(
                  key: const Key('partner_quote_summary_field'),
                  controller: _summaryCtrl,
                  label: 'Repair Scope Summary',
                  hintText: 'Parts, labour, and testing included',
                  maxLines: 2,
                  validator: (v) =>
                      (v == null || v.trim().isEmpty) ? 'Required' : null,
                ),
                const SizedBox(height: AppTokens.spaceLg),
                Wrap(
                  alignment: WrapAlignment.end,
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    GlButton(
                      label: 'Cancel',
                      variant: GlButtonVariant.outline,
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                    GlButton(
                      key: const Key('partner_quote_submit_btn'),
                      label: 'Send Quotation',
                      onPressed: () {
                        if (!(_formKey.currentState?.validate() ?? false)) {
                          return;
                        }
                        Navigator.of(context).pop((
                          amount: int.parse(_amountCtrl.text.trim()),
                          days: int.parse(_daysCtrl.text.trim()),
                          summary: _summaryCtrl.text.trim(),
                        ));
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
