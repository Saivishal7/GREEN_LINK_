import 'package:flutter/material.dart';

import '../../../core/constants/app_routes.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../demo/models/demo_persona.dart';
import '../models/dashboard_models.dart';

/// Centralized, capability-aware operational demo data.
///
/// Builds combined metrics, quick actions, capability modules, activities, and
/// flow charts from the active organisation's capabilities rather than treating
/// stakeholders as mutually exclusive roles.
abstract final class DashboardDemoData {
  static bool _hasAny(DemoOrganisationContext org, List<String> keys) {
    final caps = org.capabilities.map((c) => c.toLowerCase()).toSet();
    return keys.any((k) => caps.contains(k.toLowerCase()));
  }

  /// Returns operational summary metrics tailored to [org.capabilities].
  static List<DashboardMetricItem> metricsFor(
    DemoOrganisationContext org,
    DemoStakeholderPerspective perspective,
  ) {
    if (perspective == DemoStakeholderPerspective.platformAdmin) {
      return const [
        DashboardMetricItem(
          id: 'm-admin-orgs',
          label: 'Total Organisations',
          value: '148',
          deltaLabel: '+12 this month (Demo)',
          icon: Icons.apartment_rounded,
          accentColor: AppColors.vermilion,
          capabilityTag: 'GOVERNANCE',
        ),
        DashboardMetricItem(
          id: 'm-admin-listings',
          label: 'Active Listings',
          value: '312',
          deltaLabel: '5 material streams',
          icon: Icons.inventory_2_outlined,
          accentColor: AppColors.mustard,
          capabilityTag: 'NETWORK',
        ),
        DashboardMetricItem(
          id: 'm-admin-kyb',
          label: 'Pending KYB Audits',
          value: '4',
          deltaLabel: 'Avg. 18h turnaround',
          icon: Icons.verified_user_outlined,
          accentColor: AppColors.rose,
          capabilityTag: 'COMPLIANCE',
        ),
        DashboardMetricItem(
          id: 'm-admin-trace',
          label: 'Chain Traceability',
          value: '99.2%',
          deltaLabel: '42.6T tracked (Demo)',
          icon: Icons.qr_code_scanner_rounded,
          accentColor: AppColors.charcoal,
          capabilityTag: 'AUDIT',
        ),
      ];
    }

    final items = <DashboardMetricItem>[];

    if (_hasAny(org, ['Material Provider'])) {
      items.addAll(const [
        DashboardMetricItem(
          id: 'm-prov-listings',
          label: 'Material Listings',
          value: '14',
          deltaLabel: '1,420 kg active',
          icon: Icons.inventory_2_outlined,
          accentColor: AppColors.vermilion,
          capabilityTag: 'PROVIDER',
        ),
        DashboardMetricItem(
          id: 'm-prov-pickups',
          label: 'Pending Collections',
          value: '3',
          deltaLabel: 'Next pickup 14:30',
          icon: Icons.local_shipping_outlined,
          accentColor: AppColors.mustard,
          capabilityTag: 'PROVIDER',
        ),
      ]);
    }

    if (_hasAny(org, ['Collection'])) {
      items.addAll(const [
        DashboardMetricItem(
          id: 'm-col-pending',
          label: 'Pending Collections',
          value: '5',
          deltaLabel: '2 urgent today',
          icon: Icons.local_shipping_outlined,
          accentColor: AppColors.vermilion,
          capabilityTag: 'COLLECTION',
        ),
        DashboardMetricItem(
          id: 'm-col-done',
          label: 'Completed Operations',
          value: '42',
          deltaLabel: '98% on-time SLA',
          icon: Icons.check_circle_outline,
          accentColor: AppColors.mustard,
          capabilityTag: 'COLLECTION',
        ),
      ]);
    }

    if (_hasAny(org, ['Segregation'])) {
      items.addAll(const [
        DashboardMetricItem(
          id: 'm-seg-incoming',
          label: 'Incoming Materials',
          value: '3.2T',
          deltaLabel: '4 batches in dock',
          icon: Icons.move_to_inbox_outlined,
          accentColor: AppColors.rose,
          capabilityTag: 'SEGREGATION',
        ),
        DashboardMetricItem(
          id: 'm-seg-queue',
          label: 'Processing Queue',
          value: '6',
          deltaLabel: '94.2% purity rate',
          icon: Icons.hub_outlined,
          accentColor: AppColors.mustard,
          capabilityTag: 'SEGREGATION',
        ),
      ]);
    }

    if (_hasAny(org, ['Repair', 'Refurbishment'])) {
      items.addAll(const [
        DashboardMetricItem(
          id: 'm-rep-queue',
          label: 'Processing Queue',
          value: '18',
          deltaLabel: 'Awaiting diagnostics',
          icon: Icons.build_outlined,
          accentColor: AppColors.rose,
          capabilityTag: 'REPAIR & REFURB',
        ),
        DashboardMetricItem(
          id: 'm-rep-done',
          label: 'Completed Operations',
          value: '64',
          deltaLabel: '88% pass yield',
          icon: Icons.verified_outlined,
          accentColor: AppColors.mustard,
          capabilityTag: 'REPAIR & REFURB',
        ),
      ]);
    }

    if (_hasAny(org, ['Dismantling', 'Recycling'])) {
      items.addAll(const [
        DashboardMetricItem(
          id: 'm-rec-recovered',
          label: 'Recovered Materials',
          value: '6.8T',
          deltaLabel: 'Copper, cullet & rubber',
          icon: Icons.recycling_rounded,
          accentColor: AppColors.vermilion,
          capabilityTag: 'RECOVERY',
        ),
        DashboardMetricItem(
          id: 'm-rec-queue',
          label: 'Processing Queue',
          value: '5',
          deltaLabel: '2.1T in dismantling',
          icon: Icons.precision_manufacturing_outlined,
          accentColor: AppColors.mustard,
          capabilityTag: 'RECOVERY',
        ),
      ]);
    }

    if (_hasAny(org, ['Manufacturing', 'Material Buyer', 'Material Seller'])) {
      items.addAll(const [
        DashboardMetricItem(
          id: 'm-mkt-lots',
          label: 'Recovered Materials',
          value: '28',
          deltaLabel: 'Verified lots available',
          icon: Icons.storefront_outlined,
          accentColor: AppColors.vermilion,
          capabilityTag: 'MARKETPLACE',
        ),
        DashboardMetricItem(
          id: 'm-mkt-enq',
          label: 'Active Enquiries',
          value: '4',
          deltaLabel: '2 RFQs in review',
          icon: Icons.handshake_outlined,
          accentColor: AppColors.rose,
          capabilityTag: 'MARKETPLACE',
        ),
      ]);
    }

    // Deduplicate by label to keep combined multi-capability metrics concise.
    final seenLabels = <String>{};
    final unique = <DashboardMetricItem>[];
    for (final item in items) {
      if (seenLabels.add(item.label)) {
        unique.add(item);
      }
    }
    return unique.take(4).toList();
  }

  /// Returns quick actions relevant to [org.capabilities].
  static List<DashboardQuickAction> quickActionsFor(
    DemoOrganisationContext org,
    DemoStakeholderPerspective perspective,
  ) {
    if (perspective == DemoStakeholderPerspective.platformAdmin) {
      return const [
        DashboardQuickAction(
          id: 'qa-admin-orgs',
          label: 'Review Organisations',
          subtitle: '4 KYB applications pending',
          icon: Icons.verified_user_outlined,
          targetRoute: AppRoutes.organisations,
        ),
        DashboardQuickAction(
          id: 'qa-admin-map',
          label: 'Inspect Partner Map',
          subtitle: 'Regional coverage & hubs',
          icon: Icons.map_outlined,
          targetRoute: AppRoutes.mapExplorer,
        ),
        DashboardQuickAction(
          id: 'qa-admin-audit',
          label: 'Export Audit Log',
          subtitle: 'Chain-of-custody snapshot',
          icon: Icons.download_outlined,
          demoFeedbackMessage:
              'Chain-of-custody audit snapshot prepared.',
        ),
      ];
    }

    final actions = <DashboardQuickAction>[];

    if (_hasAny(org, ['Material Provider'])) {
      actions.add(const DashboardQuickAction(
        id: 'qa-list-mat',
        label: 'List Material',
        subtitle: 'Log e-waste, tyres, glass or wood',
        icon: Icons.add_box_outlined,
        targetRoute: AppRoutes.collections,
      ));
      actions.add(const DashboardQuickAction(
        id: 'qa-req-col',
        label: 'Request Collection',
        subtitle: 'Schedule verified partner pickup',
        icon: Icons.local_shipping_outlined,
        targetRoute: AppRoutes.collections,
      ));
    }

    if (_hasAny(org, ['Collection'])) {
      actions.add(const DashboardQuickAction(
        id: 'qa-accept-pickup',
        label: 'Accept Pickup',
        subtitle: '5 manifests awaiting dispatch',
        icon: Icons.local_shipping_outlined,
        targetRoute: AppRoutes.collections,
      ));
    }

    if (_hasAny(org, ['Segregation'])) {
      actions.add(const DashboardQuickAction(
        id: 'qa-record-receipt',
        label: 'Record Material Receipt',
        subtitle: 'Weigh & log incoming batch',
        icon: Icons.move_to_inbox_outlined,
        targetRoute: AppRoutes.recovery,
      ));
      actions.add(const DashboardQuickAction(
        id: 'qa-start-seg',
        label: 'Start Segregation',
        subtitle: 'Assign fraction grades',
        icon: Icons.hub_outlined,
        targetRoute: AppRoutes.recovery,
      ));
    }

    if (_hasAny(org, ['Repair', 'Refurbishment'])) {
      actions.add(const DashboardQuickAction(
        id: 'qa-repair-requests',
        label: 'Repair Service Requests',
        subtitle: 'Incoming household & device repair jobs',
        icon: Icons.build_circle_outlined,
        targetRoute: AppRoutes.repairs,
      ));
      actions.add(const DashboardQuickAction(
        id: 'qa-assess',
        label: 'Assess Material Condition',
        subtitle: '18 units awaiting triage',
        icon: Icons.build_outlined,
        targetRoute: AppRoutes.recovery,
      ));
    }

    if (_hasAny(org, ['Dismantling', 'Recycling'])) {
      actions.add(const DashboardQuickAction(
        id: 'qa-add-rec',
        label: 'Add Recovered Material',
        subtitle: 'Publish output lot to marketplace',
        icon: Icons.recycling_rounded,
        targetRoute: AppRoutes.recovery,
      ));
    }

    if (_hasAny(org, ['Manufacturing', 'Material Buyer', 'Material Seller'])) {
      actions.add(const DashboardQuickAction(
        id: 'qa-browse-mkt',
        label: 'Browse Marketplace',
        subtitle: 'Filter verified secondary lots',
        icon: Icons.storefront_outlined,
        targetRoute: AppRoutes.marketplace,
      ));
      actions.add(const DashboardQuickAction(
        id: 'qa-view-enq',
        label: 'View Purchase Enquiries',
        subtitle: '2 active buyer RFQs',
        icon: Icons.handshake_outlined,
        targetRoute: AppRoutes.marketplace,
      ));
    }

    return actions.take(4).toList();
  }

  /// Returns all capability-specific modules matching [org.capabilities].
  /// Multi-capability organisations automatically receive multiple modules.
  static List<CapabilityModuleData> capabilityModulesFor(
    DemoOrganisationContext org,
    DemoStakeholderPerspective perspective,
  ) {
    if (perspective == DemoStakeholderPerspective.platformAdmin) {
      return const [
        CapabilityModuleData(
          id: 'mod-admin',
          capabilityName: 'Platform Governance',
          eyebrow: 'Admin Oversight',
          title: 'Network Verification & Activity',
          summary:
              'Monitor organisation KYB verifications, active material streams, and compliance alerts.',
          accentColor: AppColors.charcoal,
          actionLabel: 'Manage Organisations',
          targetRoute: AppRoutes.organisations,
          records: [
            CapabilityRecordItem(
              code: 'KYB-209',
              title: 'Deccan Alloy Recyclers',
              subtitle: 'Capabilities: Dismantling, Recycling • Pune',
              metric: 'Docs Ready',
              statusLabel: 'Pending Review',
              statusTone: GlBadgeTone.mustard,
            ),
            CapabilityRecordItem(
              code: 'KYB-210',
              title: 'Metro Glass Cullet Works',
              subtitle: 'Capabilities: Segregation, Material Buyer • Bengaluru',
              metric: '98% Score',
              statusLabel: 'Verified',
              statusTone: GlBadgeTone.ivory,
            ),
            CapabilityRecordItem(
              code: 'AUD-88',
              title: 'E-Waste Manifest #GL-4082',
              subtitle: 'Apex Tech → Vanguard Logistics → Meridian Hub',
              metric: '1,420 kg',
              statusLabel: 'Compliant',
              statusTone: GlBadgeTone.blush,
            ),
          ],
        ),
      ];
    }

    final modules = <CapabilityModuleData>[];

    if (_hasAny(org, ['Material Provider'])) {
      modules.add(const CapabilityModuleData(
        id: 'mod-provider',
        capabilityName: 'Material Provider',
        eyebrow: 'Supply Origin',
        title: 'Listed Materials & Pickup Requests',
        summary:
            'Track outbound batches, scheduled collection windows, and partner handoffs.',
        accentColor: AppColors.vermilion,
        actionLabel: 'View Collections',
        targetRoute: AppRoutes.collections,
        records: [
          CapabilityRecordItem(
            code: 'MAT-904',
            title: 'Decommissioned Rack Servers & UPS',
            subtitle: 'Category: E-Waste • Dock B, Bengaluru',
            metric: '840 kg',
            statusLabel: 'Pickup Scheduled',
            statusTone: GlBadgeTone.mustard,
          ),
          CapabilityRecordItem(
            code: 'MAT-908',
            title: 'Tempered Partition Glass Panels',
            subtitle: 'Category: Glass • Building 4',
            metric: '580 kg',
            statusLabel: 'Awaiting Partner',
            statusTone: GlBadgeTone.blush,
          ),
        ],
      ));
    }

    if (_hasAny(org, ['Collection'])) {
      modules.add(const CapabilityModuleData(
        id: 'mod-collection',
        capabilityName: 'Collection',
        eyebrow: 'First-Mile Logistics',
        title: 'Assigned Pickups & Fleet SLA',
        summary:
            'Active manifests assigned to your vehicles with origin and destination hubs.',
        accentColor: AppColors.mustard,
        actionLabel: 'Open Collection Queue',
        targetRoute: AppRoutes.collections,
        records: [
          CapabilityRecordItem(
            code: 'COL-4082',
            title: 'Apex Tech Campus → Meridian Hub',
            subtitle: 'E-Waste • Window: 14:30–16:00',
            metric: '1,420 kg',
            statusLabel: 'En Route',
            statusTone: GlBadgeTone.vermilion,
          ),
          CapabilityRecordItem(
            code: 'COL-4079',
            title: 'Fleet Depot #3 → TerraCore Plant',
            subtitle: 'Tyres • Manifest Signed',
            metric: '2,100 kg',
            statusLabel: 'Completed',
            statusTone: GlBadgeTone.ivory,
          ),
        ],
      ));
    }

    if (_hasAny(org, ['Segregation'])) {
      modules.add(const CapabilityModuleData(
        id: 'mod-segregation',
        capabilityName: 'Segregation',
        eyebrow: 'Sorting & Grading',
        title: 'Incoming Batches & Segregation Queue',
        summary:
            'Weigh incoming loads, separate clean fractions, and route repairables before recycling.',
        accentColor: AppColors.rose,
        actionLabel: 'Open Recovery Workflow',
        targetRoute: AppRoutes.recovery,
        records: [
          CapabilityRecordItem(
            code: 'SEG-119',
            title: 'Mixed Corporate IT Lot',
            subtitle: '38% Repairable • 56% Recyclable • 6% Residue',
            metric: '1,180 kg',
            statusLabel: 'Grading',
            statusTone: GlBadgeTone.mustard,
          ),
          CapabilityRecordItem(
            code: 'SEG-116',
            title: 'Automotive Harness & Trim Batch',
            subtitle: 'Pending contamination inspection',
            metric: '760 kg',
            statusLabel: 'Inspecting',
            statusTone: GlBadgeTone.blush,
          ),
        ],
      ));
    }

    if (_hasAny(org, ['Repair', 'Refurbishment'])) {
      modules.add(const CapabilityModuleData(
        id: 'mod-repair',
        capabilityName: 'Repair & Refurbishment',
        eyebrow: 'Life Extension',
        title: 'Diagnostics Queue & Refurbished Inventory',
        summary:
            'Units routed for functional restoration prior to dismantling or secondary sale.',
        accentColor: AppColors.blush,
        actionLabel: 'Open Repair Queue',
        targetRoute: AppRoutes.recovery,
        records: [
          CapabilityRecordItem(
            code: 'REP-312',
            title: 'Enterprise Laptop Fleet (Grade B)',
            subtitle: 'SSD wipe + battery replacement in progress',
            metric: '42 Units',
            statusLabel: 'In Repair',
            statusTone: GlBadgeTone.mustard,
          ),
          CapabilityRecordItem(
            code: 'REF-298',
            title: '24V Server Power Supply Modules',
            subtitle: 'Load tested • 12-month warranty ready',
            metric: '18 Units',
            statusLabel: 'Refurbished',
            statusTone: GlBadgeTone.ivory,
          ),
        ],
      ));
    }

    if (_hasAny(org, ['Dismantling', 'Recycling'])) {
      modules.add(const CapabilityModuleData(
        id: 'mod-recycler',
        capabilityName: 'Dismantling & Recycling',
        eyebrow: 'Material Recovery',
        title: 'Processing Queue & Recovered Lots',
        summary:
            'Track extraction yields and publish verified secondary feedstock to the marketplace.',
        accentColor: AppColors.vermilion,
        actionLabel: 'Manage Recovery Lots',
        targetRoute: AppRoutes.recovery,
        records: [
          CapabilityRecordItem(
            code: 'REC-701',
            title: 'Copper-Bearing PCB Shred Fraction',
            subtitle: 'Assay: 24.5% Cu • Ready for marketplace',
            metric: '2.4 Tonnes',
            statusLabel: 'Lot Ready',
            statusTone: GlBadgeTone.mustard,
          ),
          CapabilityRecordItem(
            code: 'REC-695',
            title: 'Clear Industrial Glass Cullet',
            subtitle: 'Optical sorted • <0.3% contamination',
            metric: '4.4 Tonnes',
            statusLabel: 'Listed',
            statusTone: GlBadgeTone.ivory,
          ),
        ],
      ));
    }

    if (_hasAny(org, ['Manufacturing', 'Material Buyer', 'Material Seller'])) {
      modules.add(const CapabilityModuleData(
        id: 'mod-buyer',
        capabilityName: 'Marketplace & Procurement',
        eyebrow: 'Circular Supply & Demand',
        title: 'Available Lots & Purchase Enquiries',
        summary:
            'Active secondary material listings, buyer RFQs, and verified supply contracts.',
        accentColor: AppColors.charcoal,
        actionLabel: 'Open Marketplace',
        targetRoute: AppRoutes.marketplace,
        records: [
          CapabilityRecordItem(
            code: 'RFQ-512',
            title: '20-Mesh Crumb Rubber Feedstock',
            subtitle: 'Seller: TerraCore Metals & Polymers',
            metric: '5.5 Tonnes',
            statusLabel: 'Quote Sent',
            statusTone: GlBadgeTone.mustard,
          ),
          CapabilityRecordItem(
            code: 'LOT-884',
            title: 'Reclaimed Solid Timber Pallets',
            subtitle: 'Grade A • Kiln-treated • Coimbatore',
            metric: '3.0 Tonnes',
            statusLabel: 'Available',
            statusTone: GlBadgeTone.blush,
          ),
        ],
      ));
    }

    return modules;
  }

  /// Returns filtered operational activity items.
  static const List<DashboardActivityItem> activities = [
    DashboardActivityItem(
      id: 'act-1',
      title: 'Pickup Manifest #GL-4082 dispatched',
      detail: 'Vanguard Reverse Logistics departed Apex Tech Campus (1,420 kg E-Waste).',
      timestamp: '12m ago',
      category: 'Collection',
      statusLabel: 'In Transit',
      statusTone: GlBadgeTone.vermilion,
    ),
    DashboardActivityItem(
      id: 'act-2',
      title: 'Segregation Batch #SG-119 graded',
      detail: '38% routed to CircuitRestore Labs for repair; 56% routed to recycling.',
      timestamp: '1h ago',
      category: 'Segregation',
      statusLabel: 'Branched',
      statusTone: GlBadgeTone.mustard,
    ),
    DashboardActivityItem(
      id: 'act-3',
      title: 'Refurbishment Lot #REF-298 certified',
      detail: '18 server power modules passed diagnostics and entered secondary inventory.',
      timestamp: '2h ago',
      category: 'Recovery',
      statusLabel: 'Certified',
      statusTone: GlBadgeTone.blush,
    ),
    DashboardActivityItem(
      id: 'act-4',
      title: 'Marketplace RFQ #RFQ-512 submitted',
      detail: 'Kinetix Industrial requested 5.5T crumb rubber feedstock.',
      timestamp: '4h ago',
      category: 'Marketplace',
      statusLabel: 'Active RFQ',
      statusTone: GlBadgeTone.rose,
    ),
    DashboardActivityItem(
      id: 'act-5',
      title: 'KYB Application #KYB-210 verified',
      detail: 'Metro Glass Cullet Works approved for Segregation & Material Buying.',
      timestamp: '6h ago',
      category: 'Admin',
      statusLabel: 'Verified',
      statusTone: GlBadgeTone.ivory,
    ),
  ];

  /// Returns operational flow series for the selected chart period.
  static Map<OperationalChartPeriod, List<OperationalFlowPoint>>
      chartSeriesFor(DemoStakeholderPerspective perspective) {
    final scale = switch (perspective) {
      DemoStakeholderPerspective.platformAdmin => 4.2,
      DemoStakeholderPerspective.recycler => 1.8,
      DemoStakeholderPerspective.segregationOrganisation => 1.5,
      DemoStakeholderPerspective.collectionPartner => 1.4,
      DemoStakeholderPerspective.manufacturerBuyer => 1.3,
      DemoStakeholderPerspective.repairRefurbishmentPartner => 1.1,
      DemoStakeholderPerspective.materialProvider => 1.0,
      DemoStakeholderPerspective.household => 0.4,
    };

    List<OperationalFlowPoint> scaleList(List<OperationalFlowPoint> base) {
      return [
        for (final p in base)
          OperationalFlowPoint(
            label: p.label,
            primaryValue: double.parse((p.primaryValue * scale).toStringAsFixed(1)),
            secondaryValue:
                double.parse((p.secondaryValue * scale).toStringAsFixed(1)),
          ),
      ];
    }

    return {
      OperationalChartPeriod.days7: scaleList(const [
        OperationalFlowPoint(label: 'Mon', primaryValue: 1.2, secondaryValue: 0.9),
        OperationalFlowPoint(label: 'Tue', primaryValue: 1.6, secondaryValue: 1.3),
        OperationalFlowPoint(label: 'Wed', primaryValue: 1.4, secondaryValue: 1.1),
        OperationalFlowPoint(label: 'Thu', primaryValue: 2.1, secondaryValue: 1.7),
        OperationalFlowPoint(label: 'Fri', primaryValue: 1.9, secondaryValue: 1.6),
        OperationalFlowPoint(label: 'Sat', primaryValue: 1.1, secondaryValue: 0.8),
        OperationalFlowPoint(label: 'Sun', primaryValue: 0.8, secondaryValue: 0.6),
      ]),
      OperationalChartPeriod.days30: scaleList(const [
        OperationalFlowPoint(label: 'Wk 1', primaryValue: 6.4, secondaryValue: 5.1),
        OperationalFlowPoint(label: 'Wk 2', primaryValue: 7.8, secondaryValue: 6.5),
        OperationalFlowPoint(label: 'Wk 3', primaryValue: 8.2, secondaryValue: 7.0),
        OperationalFlowPoint(label: 'Wk 4', primaryValue: 9.5, secondaryValue: 8.3),
      ]),
      OperationalChartPeriod.days90: scaleList(const [
        OperationalFlowPoint(label: 'M1', primaryValue: 24.0, secondaryValue: 19.5),
        OperationalFlowPoint(label: 'M2', primaryValue: 29.5, secondaryValue: 24.8),
        OperationalFlowPoint(label: 'M3', primaryValue: 34.2, secondaryValue: 30.1),
      ]),
    };
  }
}

