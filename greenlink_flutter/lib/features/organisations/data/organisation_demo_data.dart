import '../../demo/models/demo_persona.dart';
import '../models/organisation_models.dart';

/// Centralised mock data for Organisation Management (Step 6).
///
/// Maps each Demo Mode perspective to realistic, multi-capability organisation
/// state without claiming backend persistence.
abstract final class OrganisationDemoData {
  static OrganisationProfileModel profileFor(
    DemoStakeholderPerspective perspective,
    DemoOrganisationContext ctx,
  ) {
    final initials = ctx.name
        .split(' ')
        .where((w) => w.isNotEmpty)
        .take(2)
        .map((w) => w[0].toUpperCase())
        .join();

    final status = switch (perspective) {
      DemoStakeholderPerspective.materialProvider => VerificationStatus.verified,
      DemoStakeholderPerspective.collectionPartner =>
        VerificationStatus.verified,
      DemoStakeholderPerspective.segregationOrganisation =>
        VerificationStatus.underReview,
      DemoStakeholderPerspective.repairRefurbishmentPartner =>
        VerificationStatus.verified,
      DemoStakeholderPerspective.recycler => VerificationStatus.verified,
      DemoStakeholderPerspective.manufacturerBuyer =>
        VerificationStatus.actionRequired,
      DemoStakeholderPerspective.platformAdmin => VerificationStatus.verified,
      DemoStakeholderPerspective.household => VerificationStatus.verified,
    };

    return OrganisationProfileModel(
      id: ctx.id,
      name: ctx.name,
      initials: initials.isEmpty ? 'GL' : initials,
      description:
          '${ctx.roleSummary}. Operating across ${ctx.materials.join(", ")} streams with multi-capability circular coordination.',
      category: ctx.roleSummary,
      verificationStatus: status,
      email: 'ops@${ctx.id.replaceAll('org-demo-', '')}.greenlink.demo',
      phone: '+91 80 4120 9800',
      website: 'https://${ctx.id.replaceAll('org-demo-', '')}.greenlink.in',
      address: 'Plot 18, Industrial Circular Corridor, Phase II',
      city: ctx.city.split(',').first.trim(),
      state: ctx.city.contains(',') ? ctx.city.split(',').last.trim() : 'IN',
      pinCode: '560100',
      registeredDate: '14 Mar 2025',
    );
  }

  static Set<OrganisationCapability> capabilitiesFor(
    DemoOrganisationContext ctx,
  ) {
    final result = <OrganisationCapability>{};
    for (final raw in ctx.capabilities) {
      final lower = raw.toLowerCase();
      for (final cap in OrganisationCapability.values) {
        if (cap.label.toLowerCase() == lower) {
          result.add(cap);
        }
      }
    }
    if (result.isEmpty) {
      result.add(OrganisationCapability.collection);
    }
    return result;
  }

  static List<OrganisationMemberModel> initialMembers() => const [
        OrganisationMemberModel(
          id: 'mem-1',
          name: 'Ananya Deshmukh',
          email: 'ananya.d@organisation.demo',
          status: MembershipStatus.active,
          permission: OrganisationPermission.owner,
          dateJoined: '14 Mar 2025',
        ),
        OrganisationMemberModel(
          id: 'mem-2',
          name: 'Rohan Kulkarni',
          email: 'rohan.k@organisation.demo',
          status: MembershipStatus.active,
          permission: OrganisationPermission.administrator,
          dateJoined: '02 Apr 2025',
        ),
        OrganisationMemberModel(
          id: 'mem-3',
          name: 'Meera Nair',
          email: 'meera.n@organisation.demo',
          status: MembershipStatus.active,
          permission: OrganisationPermission.operationsManager,
          dateJoined: '19 Jun 2025',
        ),
        OrganisationMemberModel(
          id: 'mem-4',
          name: 'Vikram Patel',
          email: 'vikram.p@organisation.demo',
          status: MembershipStatus.pendingInvite,
          permission: OrganisationPermission.member,
          dateJoined: 'Invited 2d ago',
        ),
      ];

  static List<OrganisationFacilityModel> initialFacilities(
    Set<OrganisationCapability> caps,
    String city,
  ) {
    final capList = caps.toList();
    return [
      OrganisationFacilityModel(
        id: 'fac-1',
        name: '$city Primary Operations Hub',
        type: FacilityType.segregationFacility,
        address: 'Plot 18, Industrial Circular Corridor, $city',
        contact: '+91 80 4120 9801',
        supportedCapabilities: capList,
        status: FacilityOperationalStatus.operational,
      ),
      OrganisationFacilityModel(
        id: 'fac-2',
        name: '$city North Collection & Intake Depot',
        type: FacilityType.collectionCentre,
        address: 'Unit 7, Logistics Park North, $city',
        contact: '+91 80 4120 9844',
        supportedCapabilities: [
          OrganisationCapability.collection,
          OrganisationCapability.materialProvider,
        ],
        status: FacilityOperationalStatus.operational,
      ),
      OrganisationFacilityModel(
        id: 'fac-3',
        name: '$city Secondary Feedstock Warehouse',
        type: FacilityType.warehouse,
        address: 'Bay 12, Outer Ring Freight Zone, $city',
        contact: '+91 80 4120 9890',
        supportedCapabilities: [
          OrganisationCapability.materialSelling,
          OrganisationCapability.materialBuying,
        ],
        status: FacilityOperationalStatus.maintenance,
      ),
    ];
  }

  static List<VerificationDocumentItem> documentsFor(VerificationStatus status) {
    return [
      const VerificationDocumentItem(
        title: 'Certificate of Incorporation / GST Registration',
        statusLabel: 'Submitted',
        isCompleted: true,
      ),
      const VerificationDocumentItem(
        title: 'Primary Facility Address & Contact Proof',
        statusLabel: 'Submitted',
        isCompleted: true,
      ),
      VerificationDocumentItem(
        title: 'E-Waste / Hazardous Handling Authorization',
        statusLabel: status == VerificationStatus.verified
            ? 'Verified'
            : (status == VerificationStatus.actionRequired
                ? 'Action Required'
                : 'Under Review'),
        isCompleted: status == VerificationStatus.verified,
      ),
    ];
  }
}

