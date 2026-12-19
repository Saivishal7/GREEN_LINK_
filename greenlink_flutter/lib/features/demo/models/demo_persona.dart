/// Demonstration stakeholder perspectives for exploring GreenLink in Demo Mode.
///
/// These are viewing perspectives, not mutually exclusive organisation types:
/// an organisation in GreenLink may hold multiple capabilities simultaneously.
enum DemoStakeholderPerspective {
  household(
    label: 'Household User',
    shortLabel: 'Household',
    badgeText: 'HOUSEHOLD RECYCLING',
  ),
  materialProvider(
    label: 'Material Provider',
    shortLabel: 'Provider',
    badgeText: 'SUPPLY ORIGIN',
  ),
  collectionPartner(
    label: 'Collection Partner',
    shortLabel: 'Collector',
    badgeText: 'FIRST-MILE LOGISTICS',
  ),
  segregationOrganisation(
    label: 'Segregation Organisation',
    shortLabel: 'Segregator',
    badgeText: 'SORTING & GRADING',
  ),
  repairRefurbishmentPartner(
    label: 'Repair / Refurbishment Partner',
    shortLabel: 'Repair & Refurb',
    badgeText: 'LIFE EXTENSION',
  ),
  recycler(
    label: 'Recycler',
    shortLabel: 'Recycler',
    badgeText: 'MATERIAL RECOVERY',
  ),
  manufacturerBuyer(
    label: 'Manufacturer / Material Buyer',
    shortLabel: 'Buyer',
    badgeText: 'CIRCULAR DEMAND',
  ),
  platformAdmin(
    label: 'Platform Administrator',
    shortLabel: 'Admin',
    badgeText: 'GOVERNANCE & AUDIT',
  );

  final String label;
  final String shortLabel;
  final String badgeText;

  const DemoStakeholderPerspective({
    required this.label,
    required this.shortLabel,
    required this.badgeText,
  });
}

/// Mock organisation context displayed in Demo Mode for the active perspective.
class DemoOrganisationContext {
  final String id;
  final String name;
  final String city;
  final String roleSummary;
  final List<String> capabilities;
  final List<String> materials;
  final bool isVerified;
  final String activeFocusSummary;

  const DemoOrganisationContext({
    required this.id,
    required this.name,
    required this.city,
    required this.roleSummary,
    required this.capabilities,
    required this.materials,
    required this.isVerified,
    required this.activeFocusSummary,
  });
}

/// Mock notification item shown in the workspace top bar.
class DemoNotificationItem {
  final String id;
  final String title;
  final String subtitle;
  final String timestamp;
  final bool isUnread;

  const DemoNotificationItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.timestamp,
    this.isUnread = true,
  });
}

