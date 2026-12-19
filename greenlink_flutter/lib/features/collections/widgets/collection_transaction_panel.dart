import 'package:flutter/material.dart';

import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../models/collection_operations_models.dart';

class CollectionTransactionPanel extends StatelessWidget {
  final CollectionTransaction transaction;
  final bool canManagePayments;
  final ValueChanged<CollectionTransactionType> onChangeType;
  final VoidCallback onRecordPayment;
  final VoidCallback onMarkSettled;

  const CollectionTransactionPanel({
    super.key,
    required this.transaction,
    required this.canManagePayments,
    required this.onChangeType,
    required this.onRecordPayment,
    required this.onMarkSettled,
  });

  GlBadgeTone _paymentTone(CollectionPaymentStatus status) {
    return switch (status) {
      CollectionPaymentStatus.awaitingCalculation => GlBadgeTone.ivory,
      CollectionPaymentStatus.paymentPending => GlBadgeTone.mustard,
      CollectionPaymentStatus.partiallyPaid => GlBadgeTone.blush,
      CollectionPaymentStatus.paid => GlBadgeTone.charcoal,
      CollectionPaymentStatus.paymentDisputed => GlBadgeTone.vermilion,
      CollectionPaymentStatus.refunded => GlBadgeTone.rose,
    };
  }

  @override
  Widget build(BuildContext context) {
    final t = transaction;
    final whoPaysWhom =
        t.transactionType == CollectionTransactionType.collectorPaysProvider
            ? 'Collection Org → Pays Material Provider'
            : 'Material Provider → Pays Collection Org';

    return Container(
      key: Key('col_tx_panel_${t.collectionRequestId}'),
      width: double.infinity,
      padding: const EdgeInsets.all(14),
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
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                'COLLECTION PRICING & SETTLEMENT (DEMO)',
                style: AppTypography.eyebrow(color: AppColors.vermilion)
                    .copyWith(fontSize: 11.5),
              ),
              GlStatusBadge(
                key: Key('col_payment_status_${t.collectionRequestId}'),
                label: t.paymentStatus.label,
                tone: _paymentTone(t.paymentStatus),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(AppTokens.radiusSm),
              border: Border.all(color: AppColors.borderSubtle),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  whoPaysWhom,
                  style: AppTypography.label(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  t.transactionType.flowSummary,
                  style: AppTypography.body(color: AppColors.charcoalMuted)
                      .copyWith(fontSize: 12.5),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 16,
            runSpacing: 8,
            children: [
              _TxField(
                'Estimated Qty',
                '${t.estimatedQuantity.toStringAsFixed(1)} ${t.unit}',
              ),
              _TxField(
                'Verified Qty',
                t.verifiedQuantity != null
                    ? '${t.verifiedQuantity!.toStringAsFixed(1)} ${t.unit}'
                    : 'Pending weighment',
              ),
              _TxField(
                'Rate / ${t.unit}',
                '₹${t.ratePerUnitInr.toStringAsFixed(0)}',
              ),
              _TxField(
                'Gross Material Value',
                '₹${t.grossMaterialValueInr.toStringAsFixed(0)}',
              ),
              _TxField(
                'Service Charge',
                '₹${t.serviceChargeInr.toStringAsFixed(0)}',
              ),
              _TxField(
                'Final Payable',
                '₹${t.finalPayableAmountInr.toStringAsFixed(0)}',
                highlight: true,
              ),
              _TxField(
                'Paid',
                '₹${t.paidAmountInr.toStringAsFixed(0)}',
              ),
              _TxField(
                'Outstanding',
                '₹${t.outstandingBalanceInr.toStringAsFixed(0)}',
                highlight: t.outstandingBalanceInr > 0,
              ),
            ],
          ),
          if (canManagePayments) ...[
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                SizedBox(
                  width: 240,
                  child: DropdownButton<CollectionTransactionType>(
                    key: Key('col_tx_type_dropdown_${t.collectionRequestId}'),
                    value: t.transactionType,
                    isExpanded: true,
                    items: [
                      for (final type in CollectionTransactionType.values)
                        DropdownMenuItem(
                          value: type,
                          child: Text(
                            type.label,
                            overflow: TextOverflow.ellipsis,
                            style: AppTypography.label(fontSize: 13),
                          ),
                        ),
                    ],
                    onChanged: (v) {
                      if (v != null) onChangeType(v);
                    },
                  ),
                ),
                if (t.verifiedQuantity != null &&
                    t.paymentStatus != CollectionPaymentStatus.paid) ...[
                  GlButton(
                    key: Key('col_record_payment_btn_${t.collectionRequestId}'),
                    label: 'Record Payment',
                    icon: Icons.payments_outlined,
                    variant: GlButtonVariant.outline,
                    onPressed: onRecordPayment,
                  ),
                  GlButton(
                    key: Key('col_settle_payment_btn_${t.collectionRequestId}'),
                    label: 'Mark Settled',
                    onPressed: onMarkSettled,
                  ),
                ],
              ],
            ),
          ],
          if (t.payments.isNotEmpty) ...[
            const SizedBox(height: 10),
            Text(
              'PAYMENT RECORDS',
              style: AppTypography.eyebrow(color: AppColors.charcoalMuted)
                  .copyWith(fontSize: 11),
            ),
            const SizedBox(height: 4),
            for (final p in t.payments)
              Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Text(
                  '• ₹${p.amountInr.toStringAsFixed(0)} via ${p.method.label} (${p.recordedBy})'
                  '${p.note.isNotEmpty ? ' — ${p.note}' : ''}',
                  style: AppTypography.body(color: AppColors.charcoalMuted)
                      .copyWith(fontSize: 12.5),
                ),
              ),
          ],
        ],
      ),
    );
  }
}

class _TxField extends StatelessWidget {
  final String label;
  final String value;
  final bool highlight;

  const _TxField(this.label, this.value, {this.highlight = false});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: AppTypography.eyebrow(color: AppColors.charcoalMuted)
              .copyWith(fontSize: 10.5),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: AppTypography.label(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: highlight ? AppColors.vermilion : AppColors.charcoal,
          ),
        ),
      ],
    );
  }
}

