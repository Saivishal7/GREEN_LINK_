import '../models/collection_operations_models.dart';

/// Configurable demo pricing rules and internal collection staff rosters.
///
/// Illustrative demo rates only; in production these load from Serverpod config.
abstract final class CollectionsPricingConfig {
  static const List<CollectionPricingRule> rules = [
    CollectionPricingRule(
      categoryKey: 'paper',
      ratePerUnitInr: 5,
      defaultTransactionType: CollectionTransactionType.collectorPaysProvider,
    ),
    CollectionPricingRule(
      categoryKey: 'plastic',
      ratePerUnitInr: 8,
      defaultTransactionType: CollectionTransactionType.collectorPaysProvider,
    ),
    CollectionPricingRule(
      categoryKey: 'metal',
      ratePerUnitInr: 20,
      defaultTransactionType: CollectionTransactionType.collectorPaysProvider,
    ),
    CollectionPricingRule(
      categoryKey: 'glass',
      ratePerUnitInr: 3,
      defaultTransactionType: CollectionTransactionType.collectorPaysProvider,
    ),
    CollectionPricingRule(
      categoryKey: 'e-waste',
      ratePerUnitInr: 15,
      defaultTransactionType: CollectionTransactionType.collectorPaysProvider,
    ),
    CollectionPricingRule(
      categoryKey: 'automotive',
      ratePerUnitInr: 18,
      defaultTransactionType: CollectionTransactionType.collectorPaysProvider,
    ),
    CollectionPricingRule(
      categoryKey: 'tyres',
      ratePerUnitInr: 4,
      defaultTransactionType: CollectionTransactionType.providerPaysCollector,
      serviceChargeInr: 250,
    ),
    CollectionPricingRule(
      categoryKey: 'wood',
      ratePerUnitInr: 4,
      defaultTransactionType: CollectionTransactionType.collectorPaysProvider,
    ),
  ];

  static CollectionPricingRule ruleForCategory(String category) {
    final normalized = category.trim().toLowerCase();
    for (final rule in rules) {
      if (normalized.contains(rule.categoryKey)) {
        return rule;
      }
    }
    return const CollectionPricingRule(
      categoryKey: 'other',
      ratePerUnitInr: 6,
      defaultTransactionType: CollectionTransactionType.collectorPaysProvider,
    );
  }

  static const List<CollectionStaffMember> defaultStaff = [
    CollectionStaffMember(
      id: 'STF-201',
      name: 'Ramesh Gowda',
      phone: '+91 98451 22310',
      orgId: 'org-demo-collector',
      roleTitle: 'Senior Field Collector',
    ),
    CollectionStaffMember(
      id: 'STF-202',
      name: 'Suresh Babu',
      phone: '+91 98451 22311',
      orgId: 'org-demo-collector',
      roleTitle: 'EV Van Driver & Weighment',
    ),
    CollectionStaffMember(
      id: 'STF-203',
      name: 'Kavitha Rao',
      phone: '+91 98451 22312',
      orgId: 'org-demo-collector',
      roleTitle: 'Route Coordinator & Collector',
    ),
  ];

  static List<CollectionStaffMember> staffForOrganisation(String orgId) {
    final matches = defaultStaff.where((s) => s.orgId == orgId).toList();
    if (matches.isNotEmpty) return matches;
    // Provide realistic internal staff members for any collection-capable org
    return [
      CollectionStaffMember(
        id: 'STF-$orgId-1',
        name: 'Arjun Kulkarni',
        phone: '+91 98800 44101',
        orgId: orgId,
        roleTitle: 'Field Collector',
      ),
      CollectionStaffMember(
        id: 'STF-$orgId-2',
        name: 'Deepak Verma',
        phone: '+91 98800 44102',
        orgId: orgId,
        roleTitle: 'Logistics Operator',
      ),
    ];
  }
}

