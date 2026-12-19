import '../../../core/constants/app_routes.dart';
import '../../demo/models/demo_persona.dart';
import '../models/notification_models.dart';

/// Deterministic demonstration notifications across all 8 GreenLink categories.
abstract final class NotificationsDemoData {
  static const List<AppNotificationItem> initialNotifications = [
    AppNotificationItem(
      id: 'NTF-1001',
      title: 'Pickup Manifest #COL-2026-001 Scheduled',
      description:
          'Vanguard Reverse Logistics confirmed the 14:30 intake window at Apex Tech Campus Bengaluru for 1,420 kg retired IT hardware.',
      category: NotificationCategory.collectionUpdates,
      timestampLabel: '12m ago',
      isUnread: true,
      relatedEntityId: 'COL-2026-001',
      targetRoute: AppRoutes.collections,
      relevantPerspectives: {
        DemoStakeholderPerspective.materialProvider,
        DemoStakeholderPerspective.collectionPartner,
        DemoStakeholderPerspective.platformAdmin,
      },
    ),
    AppNotificationItem(
      id: 'NTF-1002',
      title: 'New Collection Assignment #COL-2026-004',
      description:
          'A 680 kg mixed glass & wood pallet pickup from Orion Manufacturing Hub has been assigned to your fleet for acceptance.',
      category: NotificationCategory.assignmentNotifications,
      timestampLabel: '28m ago',
      isUnread: true,
      relatedEntityId: 'COL-2026-004',
      targetRoute: AppRoutes.collections,
      relevantPerspectives: {
        DemoStakeholderPerspective.collectionPartner,
        DemoStakeholderPerspective.platformAdmin,
      },
    ),
    AppNotificationItem(
      id: 'NTF-1003',
      title: 'Recovery Batch #REC-B-402 Graded & Routed',
      description:
          'Meridian Sorting & Assay Hub completed fraction grading: 62% routed to Repair & Refurbishment, 34% to Recycling, 4% residue.',
      category: NotificationCategory.recoveryUpdates,
      timestampLabel: '1h ago',
      isUnread: true,
      relatedEntityId: 'REC-B-402',
      targetRoute: AppRoutes.recovery,
      relevantPerspectives: {
        DemoStakeholderPerspective.segregationOrganisation,
        DemoStakeholderPerspective.repairRefurbishmentPartner,
        DemoStakeholderPerspective.recycler,
        DemoStakeholderPerspective.platformAdmin,
      },
    ),
    AppNotificationItem(
      id: 'NTF-1004',
      title: 'New Buyer Enquiry on Grade-A Copper Cathode',
      description:
          'Kinetix Industrial Manufacturing requested technical assay sheets and MOQ pricing for 2,400 kg recovered copper.',
      category: NotificationCategory.marketplaceEnquiries,
      timestampLabel: '2h ago',
      isUnread: true,
      relatedEntityId: 'MKT-101',
      targetRoute: '${AppRoutes.marketplace}/MKT-101',
      relevantPerspectives: {
        DemoStakeholderPerspective.recycler,
        DemoStakeholderPerspective.manufacturerBuyer,
        DemoStakeholderPerspective.platformAdmin,
      },
    ),
    AppNotificationItem(
      id: 'NTF-1005',
      title: 'Purchase Request #PR-884 Under Seller Review',
      description:
          'Your purchase request for 1,800 kg Clear Industrial Glass Cullet from TerraCore Metals & Polymers is awaiting confirmation.',
      category: NotificationCategory.purchaseRequests,
      timestampLabel: '3h ago',
      isUnread: true,
      relatedEntityId: 'MKT-106',
      targetRoute: '${AppRoutes.marketplace}/MKT-106',
      relevantPerspectives: {
        DemoStakeholderPerspective.manufacturerBuyer,
        DemoStakeholderPerspective.recycler,
        DemoStakeholderPerspective.platformAdmin,
      },
    ),
    AppNotificationItem(
      id: 'NTF-1006',
      title: 'Organisation Invitation Accepted by Ananya Rao',
      description:
          'Ananya Rao (Operations Manager) joined your active organisation workspace and completed credential acknowledgement.',
      category: NotificationCategory.organisationInvitations,
      timestampLabel: '5h ago',
      isUnread: false,
      relatedEntityId: 'MEM-002',
      targetRoute: AppRoutes.organisations,
      relevantPerspectives: {
        DemoStakeholderPerspective.materialProvider,
        DemoStakeholderPerspective.segregationOrganisation,
        DemoStakeholderPerspective.repairRefurbishmentPartner,
        DemoStakeholderPerspective.recycler,
        DemoStakeholderPerspective.platformAdmin,
      },
    ),
    AppNotificationItem(
      id: 'NTF-1007',
      title: 'KYB & Facility Compliance Verification Updated',
      description:
          'Annual e-waste & industrial handling compliance documentation has been marked Verified for the current operational cycle.',
      category: NotificationCategory.verificationUpdates,
      timestampLabel: '1d ago',
      isUnread: false,
      relatedEntityId: 'KYB-2026',
      targetRoute: AppRoutes.organisations,
      relevantPerspectives: {
        DemoStakeholderPerspective.materialProvider,
        DemoStakeholderPerspective.collectionPartner,
        DemoStakeholderPerspective.segregationOrganisation,
        DemoStakeholderPerspective.repairRefurbishmentPartner,
        DemoStakeholderPerspective.recycler,
        DemoStakeholderPerspective.manufacturerBuyer,
        DemoStakeholderPerspective.platformAdmin,
      },
    ),
    AppNotificationItem(
      id: 'NTF-1008',
      title: 'GreenLink Map Explorer Live in Workspace',
      description:
          'Discover verified collection centres, segregation hubs, repair labs, and recovered material lots by city or PIN code.',
      category: NotificationCategory.platformAnnouncements,
      timestampLabel: '2d ago',
      isUnread: false,
      relatedEntityId: 'SYS-MAP',
      targetRoute: AppRoutes.mapExplorer,
      relevantPerspectives: {},
    ),
    AppNotificationItem(
      id: 'NTF-1009',
      title: 'Refurbished Server PSU Lot Ready for Marketplace',
      description:
          'CircuitRestore Labs completed QA certification on 18 enterprise power units from Batch #REC-B-401.',
      category: NotificationCategory.recoveryUpdates,
      timestampLabel: '4h ago',
      isUnread: true,
      relatedEntityId: 'REC-B-401',
      targetRoute: AppRoutes.recovery,
      relevantPerspectives: {
        DemoStakeholderPerspective.repairRefurbishmentPartner,
        DemoStakeholderPerspective.materialProvider,
        DemoStakeholderPerspective.manufacturerBuyer,
      },
    ),
    AppNotificationItem(
      id: 'NTF-1010',
      title: '4 Partner KYB Applications Awaiting Audit',
      description:
          'Review facility permits and hazardous material clearances for newly onboarded collection and dismantling partners.',
      category: NotificationCategory.verificationUpdates,
      timestampLabel: '35m ago',
      isUnread: true,
      relatedEntityId: 'ADMIN-KYB-04',
      targetRoute: AppRoutes.organisations,
      relevantPerspectives: {
        DemoStakeholderPerspective.platformAdmin,
      },
    ),
  ];
}

