import '../models/demo_persona.dart';

/// Structured mock data for GreenLink Demo Mode personas and notifications.
abstract final class DemoPersonasData {
  static const Map<DemoStakeholderPerspective, DemoOrganisationContext>
      organisationsByPerspective = {
    DemoStakeholderPerspective.household: DemoOrganisationContext(
      id: 'org-demo-household',
      name: 'Indiranagar Household',
      city: 'Bengaluru, KA',
      roleSummary: 'Residential Material Contributor',
      capabilities: ['Material Provider'],
      materials: ['Paper', 'Plastic', 'Metal', 'Glass', 'E-Waste'],
      isVerified: true,
      activeFocusSummary:
          '2 weekly household contributions logged; 1 pickup scheduled.',
    ),
    DemoStakeholderPerspective.materialProvider: DemoOrganisationContext(
      id: 'org-demo-provider',
      name: 'Apex Tech Campus Bengaluru',
      city: 'Bengaluru, KA',
      roleSummary: 'Enterprise IT & Facility Material Provider',
      capabilities: ['Material Provider'],
      materials: ['E-Waste', 'Glass', 'Wood'],
      isVerified: true,
      activeFocusSummary:
          '3 active pickup requests scheduled across 1,420 kg of retired IT hardware.',
    ),
    DemoStakeholderPerspective.collectionPartner: DemoOrganisationContext(
      id: 'org-demo-collector',
      name: 'Vanguard Reverse Logistics',
      city: 'Hyderabad, TS',
      roleSummary: 'Multi-Stream Collection & Chain-of-Custody Fleet',
      capabilities: ['Collection', 'Segregation'],
      materials: ['E-Waste', 'Tyres', 'Automotive Parts'],
      isVerified: true,
      activeFocusSummary:
          '5 assigned pickups today with GPS-tracked custody manifests.',
    ),
    DemoStakeholderPerspective.segregationOrganisation: DemoOrganisationContext(
      id: 'org-demo-segregator',
      name: 'Meridian Sorting & Assay Hub',
      city: 'Pune, MH',
      roleSummary: 'Automated Grading, Weighing & Fraction Separation',
      capabilities: ['Segregation', 'Dismantling'],
      materials: ['E-Waste', 'Glass', 'Wood', 'Tyres'],
      isVerified: true,
      activeFocusSummary:
          '4 incoming batches awaiting fraction grading and contamination sign-off.',
    ),
    DemoStakeholderPerspective.repairRefurbishmentPartner:
        DemoOrganisationContext(
      id: 'org-demo-repair',
      name: 'CircuitRestore Labs',
      city: 'Chennai, TN',
      roleSummary: 'Component Diagnostics, Repair & Enterprise Refurbishment',
      capabilities: ['Repair', 'Refurbishment', 'Material Buyer'],
      materials: ['E-Waste', 'Automotive Parts'],
      isVerified: true,
      activeFocusSummary:
          '18 server power units & 42 laptop assemblies in active refurbishment.',
    ),
    DemoStakeholderPerspective.recycler: DemoOrganisationContext(
      id: 'org-demo-recycler',
      name: 'TerraCore Metals & Polymers',
      city: 'Ahmedabad, GJ',
      roleSummary: 'Dismantling, Hydrometallurgical Recovery & Granulation',
      capabilities: ['Dismantling', 'Recycling', 'Material Seller'],
      materials: ['E-Waste', 'Tyres', 'Glass'],
      isVerified: true,
      activeFocusSummary:
          '6.8 tonnes of Grade-A copper & cullet lots published to the marketplace.',
    ),
    DemoStakeholderPerspective.manufacturerBuyer: DemoOrganisationContext(
      id: 'org-demo-buyer',
      name: 'Kinetix Industrial Manufacturing',
      city: 'Coimbatore, TN',
      roleSummary: 'Secondary Feedstock Procurement & Remanufacturing',
      capabilities: ['Manufacturing', 'Material Buyer'],
      materials: ['Automotive Parts', 'Glass', 'E-Waste', 'Tyres'],
      isVerified: true,
      activeFocusSummary:
          '2 active RFQs for clear industrial cullet and 20-mesh crumb rubber.',
    ),
    DemoStakeholderPerspective.platformAdmin: DemoOrganisationContext(
      id: 'org-demo-admin',
      name: 'GreenLink Trust & Compliance',
      city: 'National Network',
      roleSummary: 'Platform Governance, KYB Verification & Audit Oversight',
      capabilities: ['Verification', 'Compliance Audit', 'Dispute Resolution'],
      materials: ['E-Waste', 'Automotive Parts', 'Tyres', 'Wood', 'Glass'],
      isVerified: true,
      activeFocusSummary:
          '4 partner KYB applications pending verification; 99.2% chain traceability.',
    ),
  };

  static const List<DemoNotificationItem> defaultNotifications = [
    DemoNotificationItem(
      id: 'notif-1',
      title: 'Pickup Manifest #GL-4082 Assigned',
      subtitle: 'Vanguard Reverse Logistics confirmed 14:30 intake window.',
      timestamp: '12m ago',
    ),
    DemoNotificationItem(
      id: 'notif-2',
      title: 'Segregation Batch #SG-119 Graded',
      subtitle: '94.2% clean PCB & aluminium fraction verified.',
      timestamp: '1h ago',
    ),
    DemoNotificationItem(
      id: 'notif-3',
      title: 'Marketplace Enquiry Received',
      subtitle: 'Kinetix Industrial requested 2.4T Copper-Bearing PCB lot.',
      timestamp: '3h ago',
      isUnread: false,
    ),
  ];
}

