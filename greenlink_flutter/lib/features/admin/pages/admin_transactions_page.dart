import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/utils/responsive.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../../collections/services/collections_controller.dart';
import '../../marketplace/services/marketplace_controller.dart';
import '../services/admin_intelligence_controller.dart';

class AdminTransactionsPage extends StatefulWidget {
  const AdminTransactionsPage({super.key});

  @override
  State<AdminTransactionsPage> createState() => _AdminTransactionsPageState();
}

class _AdminTransactionsPageState extends State<AdminTransactionsPage> {
  String? _typeFilter;
  String? _statusFilter;

  @override
  Widget build(BuildContext context) {
    final pad = Responsive.value<double>(
      context,
      mobile: AppTokens.spaceMd,
      tablet: AppTokens.spaceLg,
      desktop: AppTokens.spaceXl,
    );

    return SingleChildScrollView(
      key: const Key('admin_transactions_page'),
      child: ResponsiveContainer(
        padding: EdgeInsets.all(pad),
        child: ListenableBuilder(
          listenable: Listenable.merge([
            adminIntelligenceController,
            collectionsController,
            marketplaceController,
          ]),
          builder: (context, _) {
            final all = adminIntelligenceController.transactions;
            final types = all.map((t) => t.transactionType).toSet().toList()
              ..sort();
            final statuses = all.map((t) => t.statusLabel).toSet().toList()
              ..sort();

            final filtered = all.where((t) {
              if (_typeFilter != null && t.transactionType != _typeFilter) {
                return false;
              }
              if (_statusFilter != null && t.statusLabel != _statusFilter) {
                return false;
              }
              return true;
            }).toList();

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const GlSectionHeader(
                  eyebrow: 'Transaction Monitor • Demo Registry',
                  badgeTone: GlBadgeTone.mustard,
                  title: 'Collection & Marketplace Transactions',
                  subtitle:
                      'Unified view of collection settlements and buyer enquiries linked to tracked material batches. Demo values only.',
                ),
                const SizedBox(height: AppTokens.spaceLg),

                // Filters
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(AppTokens.spaceMd),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    border: Border.all(color: AppColors.charcoal, width: 1.5),
                  ),
                  child: Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      SizedBox(
                        width: 240,
                        child: DropdownButtonFormField<String?>(
                          key: const Key('admin_tx_type_filter'),
                          initialValue: _typeFilter,
                          isExpanded: true,
                          decoration: const InputDecoration(
                            labelText: 'Transaction Type',
                          ),
                          items: [
                            const DropdownMenuItem<String?>(
                              value: null,
                              child: Text('All Types'),
                            ),
                            for (final t in types)
                              DropdownMenuItem<String?>(
                                value: t,
                                child: Text(t, overflow: TextOverflow.ellipsis),
                              ),
                          ],
                          onChanged: (v) => setState(() => _typeFilter = v),
                        ),
                      ),
                      SizedBox(
                        width: 240,
                        child: DropdownButtonFormField<String?>(
                          key: const Key('admin_tx_status_filter'),
                          initialValue: _statusFilter,
                          isExpanded: true,
                          decoration: const InputDecoration(
                            labelText: 'Status',
                          ),
                          items: [
                            const DropdownMenuItem<String?>(
                              value: null,
                              child: Text('All Statuses'),
                            ),
                            for (final s in statuses)
                              DropdownMenuItem<String?>(
                                value: s,
                                child: Text(s, overflow: TextOverflow.ellipsis),
                              ),
                          ],
                          onChanged: (v) => setState(() => _statusFilter = v),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppTokens.spaceMd),

                for (final tx in filtered)
                  Container(
                    key: Key('admin_tx_row_${tx.reference}'),
                    width: double.infinity,
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.all(AppTokens.spaceMd),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      border: Border.all(color: AppColors.charcoal, width: 1.5),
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
                            Wrap(
                              spacing: 8,
                              runSpacing: 6,
                              children: [
                                Text(
                                  tx.reference,
                                  style: AppTypography.eyebrow(
                                    color: AppColors.vermilion,
                                  ),
                                ),
                                GlStatusBadge(
                                  label: tx.transactionType,
                                  tone: GlBadgeTone.ivory,
                                ),
                                GlStatusBadge(
                                  label: tx.statusLabel,
                                  tone: GlBadgeTone.mustard,
                                ),
                              ],
                            ),
                            Text(
                              tx.amountInr != null
                                  ? '₹${tx.amountInr!.toStringAsFixed(0)}'
                                  : 'Amount pending',
                              style: AppTypography.metric(fontSize: 20),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          tx.participatingOrgs,
                          style: AppTypography.subheading(fontSize: 17),
                        ),
                        const SizedBox(height: 4),
                        Wrap(
                          spacing: 12,
                          runSpacing: 6,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            Text(
                              'Batch: ${tx.batchId} • Qty: ${tx.quantityLabel} • ${tx.date.day}/${tx.date.month}/${tx.date.year}',
                              style: AppTypography.body(
                                color: AppColors.charcoalMuted,
                              ).copyWith(fontSize: 13),
                            ),
                            if (tx.batchId.startsWith('GL-BATCH-'))
                              TextButton(
                                onPressed: () =>
                                    context.go('/admin/passport/${tx.batchId}'),
                                child: const Text('View Passport →'),
                              ),
                          ],
                        ),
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

