import 'package:flutter/material.dart';

import '../../../core/utils/responsive.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../../demo/demo_session_controller.dart';
import '../../demo/models/demo_persona.dart';
import '../data/organisation_demo_data.dart';
import '../models/organisation_models.dart';
import '../widgets/org_capabilities_tab.dart';
import '../widgets/org_locations_tab.dart';
import '../widgets/org_members_tab.dart';
import '../widgets/org_overview_tab.dart';
import '../widgets/org_profile_tab.dart';
import '../widgets/org_settings_tab.dart';
import '../widgets/org_verification_tab.dart';

enum OrganisationSectionTab {
  overview('Overview', Icons.apartment_rounded),
  profile('Profile', Icons.edit_note_rounded),
  capabilities('Capabilities', Icons.hub_outlined),
  members('Members', Icons.group_outlined),
  locations('Locations', Icons.location_on_outlined),
  verification('Verification', Icons.verified_user_outlined),
  settings('Settings', Icons.tune_rounded);

  final String label;
  final IconData icon;
  const OrganisationSectionTab(this.label, this.icon);
}

/// Organisation Management workspace module (/organisations).
class OrganisationsPage extends StatefulWidget {
  const OrganisationsPage({super.key});

  @override
  State<OrganisationsPage> createState() => _OrganisationsPageState();
}

class _OrganisationsPageState extends State<OrganisationsPage> {
  OrganisationSectionTab _activeTab = OrganisationSectionTab.overview;

  late DemoStakeholderPerspective _loadedPerspective;
  late OrganisationProfileModel _profile;
  late Set<OrganisationCapability> _capabilities;
  late List<OrganisationMemberModel> _members;
  late List<OrganisationFacilityModel> _facilities;
  OrganisationSettingsModel _settings = const OrganisationSettingsModel();

  @override
  void initState() {
    super.initState();
    _loadForPerspective();
    demoSessionController.addListener(_onDemoChanged);
  }

  @override
  void dispose() {
    demoSessionController.removeListener(_onDemoChanged);
    super.dispose();
  }

  void _onDemoChanged() {
    if (_loadedPerspective != demoSessionController.activePerspective) {
      setState(_loadForPerspective);
    }
  }

  void _loadForPerspective() {
    _loadedPerspective = demoSessionController.activePerspective;
    final ctx = demoSessionController.activeOrganisation;
    _profile = OrganisationDemoData.profileFor(_loadedPerspective, ctx);
    _capabilities = OrganisationDemoData.capabilitiesFor(ctx);
    _members = OrganisationDemoData.initialMembers();
    _facilities = OrganisationDemoData.initialFacilities(
      _capabilities,
      _profile.city,
    );
  }

  void _toggleCapability(OrganisationCapability cap) {
    setState(() {
      if (_capabilities.contains(cap)) {
        if (_capabilities.length == 1) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                'An organisation must keep at least one active capability.',
              ),
            ),
          );
          return;
        }
        _capabilities.remove(cap);
      } else {
        _capabilities.add(cap);
      }
    });
  }

  void _inviteMember(
    String name,
    String email,
    OrganisationPermission perm,
  ) {
    setState(() {
      _members = [
        ..._members,
        OrganisationMemberModel(
          id: 'mem-${DateTime.now().millisecondsSinceEpoch}',
          name: name,
          email: email,
          status: MembershipStatus.pendingInvite,
          permission: perm,
          dateJoined: 'Invited just now',
        ),
      ];
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Demo Mode: Invitation queued for $email (not persisted to backend).',
        ),
      ),
    );
  }

  void _changePermission(String memberId, OrganisationPermission perm) {
    setState(() {
      _members = [
        for (final m in _members)
          if (m.id == memberId) m.copyWith(permission: perm) else m,
      ];
    });
  }

  void _removeMember(String memberId) {
    setState(() {
      _members = _members.where((m) => m.id != memberId).toList();
    });
  }

  void _addFacility(OrganisationFacilityModel facility) {
    setState(() {
      _facilities = [..._facilities, facility];
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Demo Mode: Facility "${facility.name}" added locally.',
        ),
      ),
    );
  }

  void _editFacility(OrganisationFacilityModel updated) {
    setState(() {
      _facilities = [
        for (final f in _facilities)
          if (f.id == updated.id) updated else f,
      ];
    });
  }

  @override
  Widget build(BuildContext context) {
    final pagePad = Responsive.value<double>(
      context,
      mobile: AppTokens.spaceMd,
      tablet: AppTokens.spaceLg,
      desktop: AppTokens.spaceXl,
    );

    return SingleChildScrollView(
      child: ResponsiveContainer(
        padding: EdgeInsets.all(pagePad),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const GlSectionHeader(
              eyebrow: 'Organisation Management',
              badgeTone: GlBadgeTone.rose,
              title: 'Organisation Identity, Capabilities & Facilities',
              subtitle:
                  'Manage multi-capability operations, team permissions, and regional locations. Changes in Demo Mode are simulated locally.',
            ),
            const SizedBox(height: AppTokens.spaceLg),
            // Responsive horizontal section navigation
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  for (final tab in OrganisationSectionTab.values) ...[
                    _SectionTabChip(
                      tab: tab,
                      isActive: _activeTab == tab,
                      onTap: () => setState(() => _activeTab = tab),
                    ),
                    const SizedBox(width: 8),
                  ],
                ],
              ),
            ),
            const SizedBox(height: AppTokens.spaceLg),
            switch (_activeTab) {
              OrganisationSectionTab.overview => OrgOverviewTab(
                  profile: _profile,
                  capabilities: _capabilities,
                  memberCount: _members.length,
                  facilityCount: _facilities.length,
                  onEditOrganisation: () => setState(
                    () => _activeTab = OrganisationSectionTab.profile,
                  ),
                ),
              OrganisationSectionTab.profile => OrgProfileTab(
                  profile: _profile,
                  onSave: (updated) => setState(() => _profile = updated),
                ),
              OrganisationSectionTab.capabilities => OrgCapabilitiesTab(
                  selectedCapabilities: _capabilities,
                  onToggleCapability: _toggleCapability,
                ),
              OrganisationSectionTab.members => OrgMembersTab(
                  members: _members,
                  onInviteMember: _inviteMember,
                  onChangePermission: _changePermission,
                  onRemoveMember: _removeMember,
                ),
              OrganisationSectionTab.locations => OrgLocationsTab(
                  facilities: _facilities,
                  onAddFacility: _addFacility,
                  onEditFacility: _editFacility,
                ),
              OrganisationSectionTab.verification => OrgVerificationTab(
                  status: _profile.verificationStatus,
                  onDemoStatusChanged: (s) => setState(
                    () => _profile = _profile.copyWith(verificationStatus: s),
                  ),
                ),
              OrganisationSectionTab.settings => OrgSettingsTab(
                  settings: _settings,
                  onChanged: (s) => setState(() => _settings = s),
                ),
            },
          ],
        ),
      ),
    );
  }
}

class _SectionTabChip extends StatelessWidget {
  final OrganisationSectionTab tab;
  final bool isActive;
  final VoidCallback onTap;

  const _SectionTabChip({
    required this.tab,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 120),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: isActive ? AppColors.charcoal : AppColors.white,
            borderRadius: BorderRadius.circular(AppTokens.radiusSm),
            border: Border.all(
              color: AppColors.charcoal,
              width: AppTokens.borderStandard,
            ),
            boxShadow: isActive ? AppTokens.hardShadowSm : null,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                tab.icon,
                size: 16,
                color: isActive ? AppColors.mustard : AppColors.charcoal,
              ),
              const SizedBox(width: 8),
              Text(
                tab.label,
                style: AppTypography.label(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: isActive ? AppColors.white : AppColors.charcoal,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

