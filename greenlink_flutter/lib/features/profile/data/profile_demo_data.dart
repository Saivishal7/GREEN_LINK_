import '../../demo/models/demo_persona.dart';
import '../../organisations/models/organisation_models.dart';
import '../models/profile_models.dart';

/// Deterministic user profiles mapped to Demo Mode stakeholder perspectives.
abstract final class ProfileDemoData {
  static const Map<DemoStakeholderPerspective, UserProfileModel>
      profilesByPerspective = {
    DemoStakeholderPerspective.household: UserProfileModel(
      fullName: 'Ananya Iyer',
      email: 'ananya.iyer@example.in',
      phone: '+91 98451 11223',
      designation: 'Household Contributor',
      memberRole: OrganisationPermission.member,
      accountCreatedDate: '18 Feb 2026',
    ),
    DemoStakeholderPerspective.materialProvider: UserProfileModel(
      fullName: 'Vikramaditya Nair',
      email: 'vikram.nair@apextechcampus.in',
      phone: '+91 98450 22190',
      designation: 'Head of Sustainability & IT Asset Disposition',
      memberRole: OrganisationPermission.owner,
      accountCreatedDate: '14 Jan 2026',
    ),
    DemoStakeholderPerspective.collectionPartner: UserProfileModel(
      fullName: 'Rohan Deshmukh',
      email: 'rohan.d@vanguardreverse.in',
      phone: '+91 98490 77312',
      designation: 'Fleet & Reverse Logistics Coordinator',
      memberRole: OrganisationPermission.administrator,
      accountCreatedDate: '02 Feb 2026',
    ),
    DemoStakeholderPerspective.segregationOrganisation: UserProfileModel(
      fullName: 'Meera Kulkarni',
      email: 'meera.k@meridiansorting.in',
      phone: '+91 98220 41085',
      designation: 'Chief Assay & Fraction Lead',
      memberRole: OrganisationPermission.owner,
      accountCreatedDate: '19 Jan 2026',
    ),
    DemoStakeholderPerspective.repairRefurbishmentPartner: UserProfileModel(
      fullName: 'Karthik Subramanian',
      email: 'karthik@circuitrestore.in',
      phone: '+91 98401 66420',
      designation: 'Lead Hardware Diagnostics Engineer',
      memberRole: OrganisationPermission.operationsManager,
      accountCreatedDate: '27 Jan 2026',
    ),
    DemoStakeholderPerspective.recycler: UserProfileModel(
      fullName: 'Priya Patel',
      email: 'priya.patel@terracoremetals.in',
      phone: '+91 98250 93811',
      designation: 'Director of Recovery & Secondary Feedstock',
      memberRole: OrganisationPermission.owner,
      accountCreatedDate: '08 Jan 2026',
    ),
    DemoStakeholderPerspective.manufacturerBuyer: UserProfileModel(
      fullName: 'Arjun Venkatesh',
      email: 'arjun.v@kinetixindustrial.in',
      phone: '+91 98940 55102',
      designation: 'Circular Feedstock Procurement Manager',
      memberRole: OrganisationPermission.operationsManager,
      accountCreatedDate: '05 Feb 2026',
    ),
    DemoStakeholderPerspective.platformAdmin: UserProfileModel(
      fullName: 'Nandini Sharma',
      email: 'nandini.sharma@greenlink.eco',
      phone: '+91 98111 40920',
      designation: 'Platform Trust & Compliance Officer',
      memberRole: OrganisationPermission.owner,
      accountCreatedDate: '01 Jan 2026',
    ),
  };

  static const List<DemoSecuritySession> defaultSessions = [
    DemoSecuritySession(
      id: 'SES-01',
      deviceLabel: 'Chrome 132 • Windows 11 Workstation',
      location: 'Bengaluru, IN',
      lastActive: 'Active now (Demo Session)',
      isCurrent: true,
    ),
    DemoSecuritySession(
      id: 'SES-02',
      deviceLabel: 'Safari • iPad Pro Facility Tablet',
      location: 'Pune, IN',
      lastActive: '2 hours ago',
    ),
    DemoSecuritySession(
      id: 'SES-03',
      deviceLabel: 'Android App • Dispatch Driver Handheld',
      location: 'Hyderabad, IN',
      lastActive: 'Yesterday, 18:40',
    ),
  ];
}

