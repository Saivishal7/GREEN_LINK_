import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/utils/responsive.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../models/business_model_models.dart';
import '../services/revenue_estimator_service.dart';

/// Interactive "What Could GreenLink Earn?" calculator with live INR projections.
class RevenueEstimatorSection extends StatefulWidget {
  const RevenueEstimatorSection({super.key});

  @override
  State<RevenueEstimatorSection> createState() =>
      _RevenueEstimatorSectionState();
}

class _RevenueEstimatorSectionState extends State<RevenueEstimatorSection> {
  RevenueEstimatorInput _input = const RevenueEstimatorInput();

  late final TextEditingController _collectionReqCtrl;
  late final TextEditingController _collectionFeeCtrl;
  late final TextEditingController _processingSvcCtrl;
  late final TextEditingController _processingFeeCtrl;
  late final TextEditingController _repairTxCtrl;
  late final TextEditingController _repairValCtrl;
  late final TextEditingController _repairPctCtrl;
  late final TextEditingController _marketValCtrl;
  late final TextEditingController _marketPctCtrl;
  late final TextEditingController _proSubsCtrl;

  @override
  void initState() {
    super.initState();
    _collectionReqCtrl = TextEditingController(
      text: '${_input.monthlyCollectionRequests}',
    );
    _collectionFeeCtrl = TextEditingController(
      text: '${_input.avgCollectionFeeInr}',
    );
    _processingSvcCtrl = TextEditingController(
      text: '${_input.monthlyProcessingServices}',
    );
    _processingFeeCtrl = TextEditingController(
      text: '${_input.avgProcessingFeeInr}',
    );
    _repairTxCtrl = TextEditingController(
      text: '${_input.monthlyRepairTransactions}',
    );
    _repairValCtrl = TextEditingController(
      text: '${_input.avgRepairValueInr}',
    );
    _repairPctCtrl = TextEditingController(
      text: _input.repairCommissionPercent.toStringAsFixed(0),
    );
    _marketValCtrl = TextEditingController(
      text: '${_input.monthlyMarketplaceValueInr}',
    );
    _marketPctCtrl = TextEditingController(
      text: _input.marketplaceCommissionPercent.toStringAsFixed(0),
    );
    _proSubsCtrl = TextEditingController(
      text: '${_input.professionalSubscriptions}',
    );
  }

  @override
  void dispose() {
    _collectionReqCtrl.dispose();
    _collectionFeeCtrl.dispose();
    _processingSvcCtrl.dispose();
    _processingFeeCtrl.dispose();
    _repairTxCtrl.dispose();
    _repairValCtrl.dispose();
    _repairPctCtrl.dispose();
    _marketValCtrl.dispose();
    _marketPctCtrl.dispose();
    _proSubsCtrl.dispose();
    super.dispose();
  }

  void _resetDefaults() {
    const defaults = RevenueEstimatorInput();
    setState(() {
      _input = defaults;
      _collectionReqCtrl.text = '${defaults.monthlyCollectionRequests}';
      _collectionFeeCtrl.text = '${defaults.avgCollectionFeeInr}';
      _processingSvcCtrl.text = '${defaults.monthlyProcessingServices}';
      _processingFeeCtrl.text = '${defaults.avgProcessingFeeInr}';
      _repairTxCtrl.text = '${defaults.monthlyRepairTransactions}';
      _repairValCtrl.text = '${defaults.avgRepairValueInr}';
      _repairPctCtrl.text =
          defaults.repairCommissionPercent.toStringAsFixed(0);
      _marketValCtrl.text = '${defaults.monthlyMarketplaceValueInr}';
      _marketPctCtrl.text =
          defaults.marketplaceCommissionPercent.toStringAsFixed(0);
      _proSubsCtrl.text = '${defaults.professionalSubscriptions}';
    });
  }

  int _parseNonNegativeInt(String raw) {
    final parsed = int.tryParse(raw.trim());
    if (parsed == null || parsed < 0) return 0;
    return parsed;
  }

  double _parsePercent(String raw) {
    final parsed = double.tryParse(raw.trim());
    if (parsed == null || parsed < 0) return 0;
    return parsed.clamp(0, 100);
  }

  @override
  Widget build(BuildContext context) {
    final breakdown = RevenueEstimatorService.calculate(_input);
    final isDesktop = Responsive.isDesktop(context);

    return ResponsiveContainer(
      padding: EdgeInsets.symmetric(
        horizontal: Responsive.horizontalPadding(context),
        vertical: Responsive.value<double>(
          context,
          mobile: AppTokens.spaceXl,
          tablet: AppTokens.space2xl,
          desktop: AppTokens.space3xl,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Expanded(
                child: GlSectionHeader(
                  eyebrow: 'Interactive Revenue Estimator',
                  badgeTone: GlBadgeTone.vermilion,
                  title: 'What Could GreenLink Earn?',
                  subtitle:
                      'Adjust monthly volume, fee, and commission assumptions to model potential platform revenue. All figures are illustrative projections only.',
                ),
              ),
              if (isDesktop)
                Padding(
                  padding: const EdgeInsets.only(left: AppTokens.spaceLg),
                  child: GlButton(
                    label: 'Reset Defaults',
                    variant: GlButtonVariant.outline,
                    icon: Icons.refresh,
                    iconTrailing: false,
                    onPressed: _resetDefaults,
                  ),
                ),
            ],
          ),
          if (!isDesktop) ...[
            const SizedBox(height: AppTokens.spaceMd),
            GlButton(
              label: 'Reset Defaults',
              variant: GlButtonVariant.outline,
              icon: Icons.refresh,
              iconTrailing: false,
              onPressed: _resetDefaults,
            ),
          ],
          const SizedBox(height: AppTokens.spaceXl),
          if (isDesktop)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 6, child: _buildInputsPanel()),
                const SizedBox(width: AppTokens.spaceXl),
                Expanded(flex: 5, child: _buildBreakdownPanel(breakdown)),
              ],
            )
          else
            Column(
              children: [
                _buildInputsPanel(),
                const SizedBox(height: AppTokens.spaceLg),
                _buildBreakdownPanel(breakdown),
              ],
            ),
        ],
      ),
    );
  }

  Widget _buildInputsPanel() {
    return GlCard(
      backgroundColor: AppColors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'ASSUMPTION INPUTS',
            style: AppTypography.eyebrow(color: AppColors.vermilion),
          ),
          const SizedBox(height: AppTokens.spaceMd),
          _InputGroup(
            title: '01. Collection Bookings',
            children: [
              _NumericField(
                key: const Key('est_collection_requests'),
                label: 'Monthly collection requests',
                controller: _collectionReqCtrl,
                onChanged: (v) => setState(() {
                  _input = _input.copyWith(
                    monthlyCollectionRequests: _parseNonNegativeInt(v),
                  );
                }),
              ),
              _NumericField(
                key: const Key('est_collection_fee'),
                label: 'Avg. collection fee (₹)',
                controller: _collectionFeeCtrl,
                onChanged: (v) => setState(() {
                  _input = _input.copyWith(
                    avgCollectionFeeInr: _parseNonNegativeInt(v),
                  );
                }),
              ),
            ],
          ),
          const SizedBox(height: AppTokens.spaceMd),
          _InputGroup(
            title: '02. Processing & Segregation',
            children: [
              _NumericField(
                key: const Key('est_processing_services'),
                label: 'Monthly processing services',
                controller: _processingSvcCtrl,
                onChanged: (v) => setState(() {
                  _input = _input.copyWith(
                    monthlyProcessingServices: _parseNonNegativeInt(v),
                  );
                }),
              ),
              _NumericField(
                key: const Key('est_processing_fee'),
                label: 'Avg. processing fee (₹)',
                controller: _processingFeeCtrl,
                onChanged: (v) => setState(() {
                  _input = _input.copyWith(
                    avgProcessingFeeInr: _parseNonNegativeInt(v),
                  );
                }),
              ),
            ],
          ),
          const SizedBox(height: AppTokens.spaceMd),
          _InputGroup(
            title: '03. Repair & Refurbishment',
            children: [
              _NumericField(
                key: const Key('est_repair_tx'),
                label: 'Monthly transactions',
                controller: _repairTxCtrl,
                onChanged: (v) => setState(() {
                  _input = _input.copyWith(
                    monthlyRepairTransactions: _parseNonNegativeInt(v),
                  );
                }),
              ),
              _NumericField(
                key: const Key('est_repair_value'),
                label: 'Avg. value (₹)',
                controller: _repairValCtrl,
                onChanged: (v) => setState(() {
                  _input = _input.copyWith(
                    avgRepairValueInr: _parseNonNegativeInt(v),
                  );
                }),
              ),
              _NumericField(
                key: const Key('est_repair_pct'),
                label: 'Commission (%)',
                controller: _repairPctCtrl,
                allowDecimal: true,
                onChanged: (v) => setState(() {
                  _input = _input.copyWith(
                    repairCommissionPercent: _parsePercent(v),
                  );
                }),
              ),
            ],
          ),
          const SizedBox(height: AppTokens.spaceMd),
          _InputGroup(
            title: '04. Material Marketplace',
            children: [
              _NumericField(
                key: const Key('est_marketplace_value'),
                label: 'Monthly GMV (₹)',
                controller: _marketValCtrl,
                onChanged: (v) => setState(() {
                  _input = _input.copyWith(
                    monthlyMarketplaceValueInr: _parseNonNegativeInt(v),
                  );
                }),
              ),
              _NumericField(
                key: const Key('est_marketplace_pct'),
                label: 'Commission (%)',
                controller: _marketPctCtrl,
                allowDecimal: true,
                onChanged: (v) => setState(() {
                  _input = _input.copyWith(
                    marketplaceCommissionPercent: _parsePercent(v),
                  );
                }),
              ),
            ],
          ),
          const SizedBox(height: AppTokens.spaceMd),
          _InputGroup(
            title: '05. Professional Subscriptions (₹999/mo)',
            children: [
              _NumericField(
                key: const Key('est_pro_subs'),
                label: 'Professional organisations',
                controller: _proSubsCtrl,
                onChanged: (v) => setState(() {
                  _input = _input.copyWith(
                    professionalSubscriptions: _parseNonNegativeInt(v),
                  );
                }),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBreakdownPanel(RevenueEstimateBreakdown breakdown) {
    final items = [
      (
        'Collection revenue',
        breakdown.collectionRevenue,
        AppColors.vermilion,
        '${_input.monthlyCollectionRequests} × ₹${_input.avgCollectionFeeInr}',
      ),
      (
        'Processing revenue',
        breakdown.processingRevenue,
        AppColors.mustard,
        '${_input.monthlyProcessingServices} × ₹${_input.avgProcessingFeeInr}',
      ),
      (
        'Repair/refurbishment commission',
        breakdown.repairCommission,
        AppColors.rose,
        '${_input.monthlyRepairTransactions} × ₹${_input.avgRepairValueInr} × ${_input.repairCommissionPercent.toStringAsFixed(1)}%',
      ),
      (
        'Marketplace commission',
        breakdown.marketplaceCommission,
        AppColors.blush,
        '${RevenueEstimatorService.formatInr(_input.monthlyMarketplaceValueInr)} × ${_input.marketplaceCommissionPercent.toStringAsFixed(1)}%',
      ),
      (
        'Subscription revenue',
        breakdown.subscriptionRevenue,
        AppColors.charcoal,
        '${_input.professionalSubscriptions} × ₹${RevenueEstimatorService.professionalSubscriptionFeeInr}',
      ),
    ];

    final total = breakdown.totalMonthlyRevenue;

    return Column(
      children: [
        GlCard(
          backgroundColor: AppColors.charcoal,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const GlStatusBadge(
                label: 'Illustrative Projection',
                tone: GlBadgeTone.mustard,
              ),
              const SizedBox(height: AppTokens.spaceMd),
              Text(
                'ESTIMATED TOTAL MONTHLY REVENUE',
                style: AppTypography.eyebrow(
                  color: AppColors.ivory.withValues(alpha: 0.75),
                ).copyWith(fontSize: 12),
              ),
              const SizedBox(height: 6),
              Text(
                RevenueEstimatorService.formatInr(
                  breakdown.totalMonthlyRevenue,
                ),
                key: const Key('est_total_monthly'),
                style: AppTypography.metric(
                  fontSize: 42,
                  color: AppColors.white,
                ),
              ),
              const SizedBox(height: AppTokens.spaceMd),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppTokens.spaceMd),
                decoration: BoxDecoration(
                  color: AppColors.ivory.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(AppTokens.radiusSm),
                  border: Border.all(
                    color: AppColors.ivory.withValues(alpha: 0.25),
                  ),
                ),
                child: Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 8,
                  runSpacing: 4,
                  children: [
                    Text(
                      'ESTIMATED ANNUAL REVENUE',
                      style: AppTypography.eyebrow(color: AppColors.mustard)
                          .copyWith(fontSize: 12),
                    ),
                    Text(
                      RevenueEstimatorService.formatInr(
                        breakdown.estimatedAnnualRevenue,
                      ),
                      key: const Key('est_total_annual'),
                      style: AppTypography.metric(
                        fontSize: 22,
                        color: AppColors.ivory,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppTokens.spaceMd),
        GlCard(
          backgroundColor: AppColors.white,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'LIVE STREAM BREAKDOWN',
                style: AppTypography.eyebrow(color: AppColors.charcoalMuted)
                    .copyWith(fontSize: 12),
              ),
              const SizedBox(height: AppTokens.spaceMd),
              for (final (label, amount, color, formula) in items) ...[
                _BreakdownRow(
                  label: label,
                  formula: formula,
                  amountText: RevenueEstimatorService.formatInr(amount),
                  share: total > 0 ? amount / total : 0,
                  barColor: color,
                ),
                const SizedBox(height: 12),
              ],
              const Divider(color: AppColors.borderSubtle),
              const SizedBox(height: 8),
              Text(
                'Disclaimer: Outputs are illustrative projections based solely on the assumptions entered above—not actual GreenLink revenue or guaranteed income.',
                style: AppTypography.body(color: AppColors.charcoalMuted)
                    .copyWith(fontSize: 12),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _InputGroup extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const _InputGroup({
    required this.title,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppTokens.spaceMd),
      decoration: BoxDecoration(
        color: AppColors.ivory,
        borderRadius: BorderRadius.circular(AppTokens.radiusSm),
        border: Border.all(color: AppColors.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppTypography.label(
              fontSize: 13,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: AppTokens.spaceSm),
          LayoutBuilder(
            builder: (context, constraints) {
              final cols = constraints.maxWidth < 420 ? 1 : children.length;
              const gap = AppTokens.spaceSm;
              final fieldWidth = (constraints.maxWidth - gap * (cols - 1)) / cols;
              return Wrap(
                spacing: gap,
                runSpacing: gap,
                children: [
                  for (final child in children)
                    SizedBox(width: fieldWidth, child: child),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _NumericField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final bool allowDecimal;

  const _NumericField({
    super.key,
    required this.label,
    required this.controller,
    required this.onChanged,
    this.allowDecimal = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTypography.body(color: AppColors.charcoalMuted)
              .copyWith(fontSize: 12),
        ),
        const SizedBox(height: 4),
        TextField(
          controller: controller,
          keyboardType: TextInputType.numberWithOptions(decimal: allowDecimal),
          inputFormatters: [
            FilteringTextInputFormatter.allow(
              allowDecimal ? RegExp(r'[0-9.]') : RegExp(r'[0-9]'),
            ),
          ],
          onChanged: onChanged,
          style: AppTypography.label(
            fontSize: 14,
            fontWeight: FontWeight.w700,
          ),
          decoration: const InputDecoration(
            isDense: true,
            contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          ),
        ),
      ],
    );
  }
}

class _BreakdownRow extends StatelessWidget {
  final String label;
  final String formula;
  final String amountText;
  final double share;
  final Color barColor;

  const _BreakdownRow({
    required this.label,
    required this.formula,
    required this.amountText,
    required this.share,
    required this.barColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                label,
                style: AppTypography.label(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Text(
              amountText,
              style: AppTypography.metric(fontSize: 16),
            ),
          ],
        ),
        const SizedBox(height: 2),
        Text(
          formula,
          style: AppTypography.body(color: AppColors.charcoalMuted)
              .copyWith(fontSize: 12.5),
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(2),
          child: LinearProgressIndicator(
            value: share.clamp(0.0, 1.0),
            minHeight: 7,
            backgroundColor: AppColors.ivory,
            valueColor: AlwaysStoppedAnimation<Color>(barColor),
          ),
        ),
      ],
    );
  }
}

