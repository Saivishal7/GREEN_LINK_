/// Internal staff member belonging to a collection organisation.
class CollectionStaffMember {
  final String id;
  final String name;
  final String phone;
  final String orgId;
  final String roleTitle;

  const CollectionStaffMember({
    required this.id,
    required this.name,
    required this.phone,
    required this.orgId,
    required this.roleTitle,
  });
}

/// Separate internal collector assignment record (never conflated with
/// external organisation ownership).
class InternalCollectorAssignment {
  final String collectionRequestId;
  final String collectionOrgId;
  final String collectionOrgName;
  final String collectorId;
  final String collectorName;
  final String assignedByMemberName;
  final DateTime assignedAt;
  final String? instructions;

  const InternalCollectorAssignment({
    required this.collectionRequestId,
    required this.collectionOrgId,
    required this.collectionOrgName,
    required this.collectorId,
    required this.collectorName,
    required this.assignedByMemberName,
    required this.assignedAt,
    this.instructions,
  });
}

/// Separate collection schedule & rescheduling record.
class CollectionSchedule {
  final String collectionRequestId;
  final DateTime pickupDate;
  final String timeSlot;
  final String? instructions;
  final int rescheduledCount;

  const CollectionSchedule({
    required this.collectionRequestId,
    required this.pickupDate,
    required this.timeSlot,
    this.instructions,
    this.rescheduledCount = 0,
  });

  CollectionSchedule copyWith({
    DateTime? pickupDate,
    String? timeSlot,
    String? instructions,
    int? rescheduledCount,
  }) {
    return CollectionSchedule(
      collectionRequestId: collectionRequestId,
      pickupDate: pickupDate ?? this.pickupDate,
      timeSlot: timeSlot ?? this.timeSlot,
      instructions: instructions ?? this.instructions,
      rescheduledCount: rescheduledCount ?? this.rescheduledCount,
    );
  }
}

enum CollectionTransactionType {
  collectorPaysProvider(
    'Collector Pays Provider',
    'Provider → Material handover → Collection org → Pays provider',
  ),
  providerPaysCollector(
    'Provider Pays Collection Fee',
    'Provider → Material handover + Service fee → Collection org',
  );

  final String label;
  final String flowSummary;

  const CollectionTransactionType(this.label, this.flowSummary);
}

enum CollectionPaymentStatus {
  awaitingCalculation('Awaiting Calculation'),
  paymentPending('Payment Pending'),
  partiallyPaid('Partially Paid'),
  paid('Paid'),
  paymentDisputed('Payment Disputed'),
  refunded('Refunded');

  final String label;
  const CollectionPaymentStatus(this.label);
}

enum CollectionPaymentMethod {
  cash('Cash'),
  upi('UPI'),
  bankTransfer('Bank Transfer');

  final String label;
  const CollectionPaymentMethod(this.label);
}

class CollectionPricingRule {
  final String categoryKey;
  final double ratePerUnitInr;
  final CollectionTransactionType defaultTransactionType;
  final double serviceChargeInr;

  const CollectionPricingRule({
    required this.categoryKey,
    required this.ratePerUnitInr,
    required this.defaultTransactionType,
    this.serviceChargeInr = 0,
  });
}

class CollectionPaymentRecord {
  final String id;
  final String transactionId;
  final CollectionPaymentMethod method;
  final double amountInr;
  final DateTime paidAt;
  final String recordedBy;
  final String note;

  const CollectionPaymentRecord({
    required this.id,
    required this.transactionId,
    required this.method,
    required this.amountInr,
    required this.paidAt,
    required this.recordedBy,
    this.note = '',
  });
}

/// Separate financial transaction & payment settlement model for a collection.
class CollectionTransaction {
  final String id;
  final String collectionRequestId;
  final CollectionTransactionType transactionType;
  final double estimatedQuantity;
  final double? verifiedQuantity;
  final String unit;
  final double ratePerUnitInr;
  final double grossMaterialValueInr;
  final double serviceChargeInr;
  final double finalPayableAmountInr;
  final double paidAmountInr;
  final CollectionPaymentStatus paymentStatus;
  final List<CollectionPaymentRecord> payments;

  const CollectionTransaction({
    required this.id,
    required this.collectionRequestId,
    required this.transactionType,
    required this.estimatedQuantity,
    this.verifiedQuantity,
    required this.unit,
    required this.ratePerUnitInr,
    required this.grossMaterialValueInr,
    required this.serviceChargeInr,
    required this.finalPayableAmountInr,
    required this.paidAmountInr,
    required this.paymentStatus,
    required this.payments,
  });

  double get outstandingBalanceInr =>
      (finalPayableAmountInr - paidAmountInr).clamp(0.0, double.infinity);

  CollectionTransaction copyWith({
    CollectionTransactionType? transactionType,
    double? verifiedQuantity,
    double? grossMaterialValueInr,
    double? serviceChargeInr,
    double? finalPayableAmountInr,
    double? paidAmountInr,
    CollectionPaymentStatus? paymentStatus,
    List<CollectionPaymentRecord>? payments,
  }) {
    return CollectionTransaction(
      id: id,
      collectionRequestId: collectionRequestId,
      transactionType: transactionType ?? this.transactionType,
      estimatedQuantity: estimatedQuantity,
      verifiedQuantity: verifiedQuantity ?? this.verifiedQuantity,
      unit: unit,
      ratePerUnitInr: ratePerUnitInr,
      grossMaterialValueInr:
          grossMaterialValueInr ?? this.grossMaterialValueInr,
      serviceChargeInr: serviceChargeInr ?? this.serviceChargeInr,
      finalPayableAmountInr:
          finalPayableAmountInr ?? this.finalPayableAmountInr,
      paidAmountInr: paidAmountInr ?? this.paidAmountInr,
      paymentStatus: paymentStatus ?? this.paymentStatus,
      payments: payments ?? this.payments,
    );
  }
}

