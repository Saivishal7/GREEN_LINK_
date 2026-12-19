import 'package:flutter/material.dart';

import '../../../core/utils/validators.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../models/organisation_models.dart';

class OrgMembersTab extends StatelessWidget {
  final List<OrganisationMemberModel> members;
  final void Function(String name, String email, OrganisationPermission perm)
      onInviteMember;
  final void Function(String memberId, OrganisationPermission perm)
      onChangePermission;
  final ValueChanged<String> onRemoveMember;

  const OrgMembersTab({
    super.key,
    required this.members,
    required this.onInviteMember,
    required this.onChangePermission,
    required this.onRemoveMember,
  });

  Future<void> _showInviteDialog(BuildContext context) async {
    final result = await showDialog<
        ({String name, String email, OrganisationPermission perm})>(
      context: context,
      builder: (_) => const _InviteMemberDialog(),
    );
    if (result != null) {
      onInviteMember(result.name, result.email, result.perm);
    }
  }

  Future<void> _confirmRemove(
    BuildContext context,
    OrganisationMemberModel member,
  ) async {
    final confirmed = await GlDialog.show(
      context,
      title: 'Remove Member?',
      message:
          'Remove ${member.name} (${member.email}) from this organisation in Demo Mode?',
      confirmLabel: 'Remove',
      cancelLabel: 'Cancel',
    );
    if (confirmed == true) {
      onRemoveMember(member.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    final pendingCount = members
        .where((m) => m.status == MembershipStatus.pendingInvite)
        .length;

    return GlCard(
      backgroundColor: AppColors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: AppTokens.spaceMd,
            runSpacing: AppTokens.spaceSm,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Members & Permissions (${members.length})',
                    style: AppTypography.subheading(fontSize: 22),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Permissions govern team access and are separate from organisation capabilities. $pendingCount pending invitation(s).',
                    style: AppTypography.body(color: AppColors.charcoalMuted)
                        .copyWith(fontSize: 13),
                  ),
                ],
              ),
              GlButton(
                key: const Key('invite_member_button'),
                label: 'Invite Member',
                icon: Icons.person_add_outlined,
                iconTrailing: false,
                onPressed: () => _showInviteDialog(context),
              ),
            ],
          ),
          const SizedBox(height: AppTokens.spaceLg),
          for (int i = 0; i < members.length; i++) ...[
            _MemberRow(
              member: members[i],
              onPermissionChanged: (perm) =>
                  onChangePermission(members[i].id, perm),
              onRemove: () => _confirmRemove(context, members[i]),
            ),
            if (i < members.length - 1)
              const Divider(color: AppColors.borderSubtle),
          ],
        ],
      ),
    );
  }
}

class _MemberRow extends StatelessWidget {
  final OrganisationMemberModel member;
  final ValueChanged<OrganisationPermission> onPermissionChanged;
  final VoidCallback onRemove;

  const _MemberRow({
    required this.member,
    required this.onPermissionChanged,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final isPending = member.status == MembershipStatus.pendingInvite;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: AppTokens.spaceMd,
        runSpacing: AppTokens.spaceSm,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: 8,
                runSpacing: 4,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(
                    member.name,
                    style: AppTypography.label(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  GlStatusBadge(
                    label: member.status.label,
                    tone: isPending ? GlBadgeTone.mustard : GlBadgeTone.ivory,
                  ),
                ],
              ),
              const SizedBox(height: 2),
              Text(
                '${member.email} • ${member.dateJoined}',
                style: AppTypography.body(color: AppColors.charcoalMuted)
                    .copyWith(fontSize: 13),
              ),
            ],
          ),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              SizedBox(
                width: 215,
                child: DropdownButtonFormField<OrganisationPermission>(
                  initialValue: member.permission,
                  isExpanded: true,
                  isDense: true,
                  decoration: const InputDecoration(
                    isDense: true,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 8,
                    ),
                  ),
                  items: [
                    for (final perm in OrganisationPermission.values)
                      DropdownMenuItem(
                        value: perm,
                        child: Text(
                          perm.label,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.label(fontSize: 12),
                        ),
                      ),
                  ],
                  onChanged: (v) {
                    if (v != null) onPermissionChanged(v);
                  },
                ),
              ),
              IconButton(
                tooltip: 'Remove ${member.name}',
                onPressed: onRemove,
                icon: const Icon(
                  Icons.delete_outline,
                  color: AppColors.error,
                  size: 20,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _InviteMemberDialog extends StatefulWidget {
  const _InviteMemberDialog();

  @override
  State<_InviteMemberDialog> createState() => _InviteMemberDialogState();
}

class _InviteMemberDialogState extends State<_InviteMemberDialog> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  OrganisationPermission _selectedPerm = OrganisationPermission.member;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 440),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppTokens.spaceLg),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Invite Team Member (Demo)',
                  style: AppTypography.subheading(fontSize: 22),
                ),
                const SizedBox(height: AppTokens.spaceMd),
                GlTextField(
                  key: const Key('invite_member_name'),
                  controller: _nameCtrl,
                  label: 'Full Name',
                  validator: (v) =>
                      AuthValidators.requiredField(v, 'Member name'),
                ),
                const SizedBox(height: AppTokens.spaceMd),
                GlTextField(
                  key: const Key('invite_member_email'),
                  controller: _emailCtrl,
                  label: 'Email Address',
                  validator: AuthValidators.email,
                ),
                const SizedBox(height: AppTokens.spaceMd),
                Text(
                  'PERMISSION LEVEL',
                  style: AppTypography.eyebrow().copyWith(fontSize: 11),
                ),
                const SizedBox(height: 6),
                DropdownButtonFormField<OrganisationPermission>(
                  initialValue: _selectedPerm,
                  isExpanded: true,
                  items: [
                    for (final p in OrganisationPermission.values)
                      DropdownMenuItem(value: p, child: Text(p.label)),
                  ],
                  onChanged: (v) {
                    if (v != null) setState(() => _selectedPerm = v);
                  },
                ),
                const SizedBox(height: AppTokens.spaceLg),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    GlButton(
                      label: 'Cancel',
                      variant: GlButtonVariant.outline,
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                    const SizedBox(width: 8),
                    GlButton(
                      key: const Key('invite_member_submit'),
                      label: 'Send Invite',
                      onPressed: () {
                        if (_formKey.currentState?.validate() ?? false) {
                          Navigator.of(context).pop((
                            name: _nameCtrl.text.trim(),
                            email: _emailCtrl.text.trim(),
                            perm: _selectedPerm,
                          ));
                        }
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

