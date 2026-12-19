import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/utils/responsive.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../../marketplace/services/marketplace_controller.dart';
import '../models/admin_models.dart';
import '../services/admin_intelligence_controller.dart';

class AdminBatchRegistryPage extends StatefulWidget {
  const AdminBatchRegistryPage({super.key});

  @override
  State<AdminBatchRegistryPage> createState() => _AdminBatchRegistryPageState();
}

class _AdminBatchRegistryPageState extends State<AdminBatchRegistryPage> {
  final _searchCtrl = TextEditingController();
  String _searchQuery = '';
  String? _materialTypeFilter;
  MaterialBatchLifecycleStage? _stageFilter;
  MaterialBatchStatus? _statusFilter;
  String? _orgFilter;

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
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
      key: const Key('admin_batch_registry_page'),
      child: ResponsiveContainer(
        padding: EdgeInsets.all(pad),
        child: ListenableBuilder(
          listenable: Listenable.merge([
            adminIntelligenceController,
            marketplaceController,
          ]),
          builder: (context, _) {
            final all = adminIntelligenceController.batches;
            final materialTypes = all.map((b) => b.materialType).toSet().toList()
              ..sort();
            final orgs = all
                .map((b) => b.currentCustodian)
                .whereType<String>()
                .toSet()
                .toList()
              ..sort();

            final filtered = all.where((b) {
              if (_searchQuery.trim().isNotEmpty) {
                final q = _searchQuery.trim().toLowerCase();
                if (!b.batchId.toLowerCase().contains(q) &&
                    !b.materialName.toLowerCase().contains(q)) {
                  return false;
                }
              }
              if (_materialTypeFilter != null &&
                  b.materialType != _materialTypeFilter) {
                return false;
              }
              if (_stageFilter != null && b.currentStage != _stageFilter) {
                return false;
              }
              if (_statusFilter != null && b.status != _statusFilter) {
                return false;
              }
              if (_orgFilter != null && b.currentCustodian != _orgFilter) {
                return false;
              }
              return true;
            }).toList();

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const GlSectionHeader(
                  eyebrow: 'Material Batch Registry • Admin Intelligence',
                  badgeTone: GlBadgeTone.vermilion,
                  title: 'Trackable Physical Material Batches',
                  subtitle:
                      'Derived directly from active listings and recovery records. Select any batch to open its Material Passport.',
                ),
                const SizedBox(height: AppTokens.spaceLg),

                // Search & Filters
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(AppTokens.spaceMd),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    border: Border.all(color: AppColors.charcoal, width: 1.5),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      GlTextField(
                        key: const Key('admin_registry_search'),
                        controller: _searchCtrl,
                        label: 'Search by Batch ID or Material Name',
                        hintText: 'e.g. GL-BATCH-2026-000143',
                        onChanged: (v) => setState(() => _searchQuery = v),
                      ),
                      const SizedBox(height: AppTokens.spaceMd),
                      Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        children: [
                          _FilterDropdown<String>(
                            key: const Key('admin_filter_material'),
                            label: 'Material Type',
                            value: _materialTypeFilter,
                            items: materialTypes,
                            itemLabel: (v) => v,
                            onChanged: (v) =>
                                setState(() => _materialTypeFilter = v),
                          ),
                          _FilterDropdown<MaterialBatchLifecycleStage>(
                            key: const Key('admin_filter_stage'),
                            label: 'Lifecycle Stage',
                            value: _stageFilter,
                            items: MaterialBatchLifecycleStage.values,
                            itemLabel: (v) => v.label,
                            onChanged: (v) => setState(() => _stageFilter = v),
                          ),
                          _FilterDropdown<MaterialBatchStatus>(
                            key: const Key('admin_filter_status'),
                            label: 'Status',
                            value: _statusFilter,
                            items: MaterialBatchStatus.values,
                            itemLabel: (v) => v.label,
                            onChanged: (v) => setState(() => _statusFilter = v),
                          ),
                          _FilterDropdown<String>(
                            key: const Key('admin_filter_org'),
                            label: 'Organisation',
                            value: _orgFilter,
                            items: orgs,
                            itemLabel: (v) => v,
                            onChanged: (v) => setState(() => _orgFilter = v),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppTokens.spaceMd),
                Text(
                  'SHOWING ${filtered.length} OF ${all.length} BATCHES',
                  style: AppTypography.eyebrow(color: AppColors.charcoalMuted)
                      .copyWith(fontSize: 12),
                ),
                const SizedBox(height: AppTokens.spaceMd),

                if (filtered.isEmpty)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(AppTokens.spaceLg),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      border: Border.all(color: AppColors.charcoal, width: 1.5),
                    ),
                    child: Text(
                      'No batches match the active search or filters.',
                      style: AppTypography.body(color: AppColors.charcoalMuted),
                    ),
                  )
                else
                  for (final batch in filtered) ...[
                    InkWell(
                      key: Key('admin_batch_row_${batch.batchId}'),
                      onTap: () =>
                          context.go('/admin/passport/${batch.batchId}'),
                      child: Container(
                        width: double.infinity,
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.all(AppTokens.spaceMd),
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          border: Border.all(
                            color: AppColors.charcoal,
                            width: 1.5,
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
                                Wrap(
                                  spacing: 8,
                                  runSpacing: 6,
                                  children: [
                                    Text(
                                      batch.batchId,
                                      style: AppTypography.eyebrow(
                                        color: AppColors.vermilion,
                                      ),
                                    ),
                                    GlStatusBadge(
                                      label: batch.materialType,
                                      tone: GlBadgeTone.ivory,
                                    ),
                                    GlStatusBadge(
                                      label: batch.currentStage.label,
                                      tone: GlBadgeTone.mustard,
                                    ),
                                    GlStatusBadge(
                                      label: batch.status.label,
                                      tone: batch.status ==
                                              MaterialBatchStatus.flagged
                                          ? GlBadgeTone.vermilion
                                          : GlBadgeTone.blush,
                                    ),
                                  ],
                                ),
                                Text(
                                  '${batch.originalQuantity.toStringAsFixed(0)} ${batch.unit}',
                                  style: AppTypography.metric(fontSize: 20),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text(
                              batch.materialName,
                              style: AppTypography.subheading(fontSize: 18),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Custodian: ${batch.currentCustodian ?? 'Not recorded'} • Created: ${batch.createdAt.day}/${batch.createdAt.month}/${batch.createdAt.year} • Tap for Material Passport →',
                              style: AppTypography.body(
                                color: AppColors.charcoalMuted,
                              ).copyWith(fontSize: 13),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
              ],
            );
          },
        ),
      ),
    );
  }
}

class _FilterDropdown<T> extends StatelessWidget {
  final String label;
  final T? value;
  final List<T> items;
  final String Function(T) itemLabel;
  final ValueChanged<T?> onChanged;

  const _FilterDropdown({
    super.key,
    required this.label,
    required this.value,
    required this.items,
    required this.itemLabel,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 210,
      child: DropdownButtonFormField<T?>(
        initialValue: value,
        isExpanded: true,
        decoration: InputDecoration(labelText: label),
        items: [
          DropdownMenuItem<T?>(
            value: null,
            child: const Text('All'),
          ),
          for (final item in items)
            DropdownMenuItem<T?>(
              value: item,
              child: Text(
                itemLabel(item),
                overflow: TextOverflow.ellipsis,
              ),
            ),
        ],
        onChanged: onChanged,
      ),
    );
  }
}

