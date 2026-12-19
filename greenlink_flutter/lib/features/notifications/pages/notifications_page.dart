import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/utils/responsive.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../../demo/demo_session_controller.dart';
import '../models/notification_models.dart';
import '../services/notifications_controller.dart';

/// Full Notification Centre for the active Demo Mode organisation perspective.
class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  NotificationCategory? _selectedCategory;
  bool _unreadOnly = false;
  String? _selectedNotificationId;

  Future<void> _confirmClearAll(BuildContext context) async {
    final confirmed = await GlDialog.show(
      context,
      title: 'Clear All Notifications',
      message:
          'Remove all notifications for ${demoSessionController.activeOrganisation.name} in this demo session?',
      confirmLabel: 'Clear All',
      cancelLabel: 'Cancel',
    );
    if (confirmed == true && context.mounted) {
      notificationsController.clearAllFor(
        demoSessionController.activePerspective,
      );
      setState(() => _selectedNotificationId = null);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Notifications cleared for this demo session.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);
    final isMobile = Responsive.isMobile(context);

    return ListenableBuilder(
      listenable: Listenable.merge([
        demoSessionController,
        notificationsController,
      ]),
      builder: (context, _) {
        final perspective = demoSessionController.activePerspective;
        final org = demoSessionController.activeOrganisation;
        final allForOrg = notificationsController.notificationsFor(perspective);
        final unreadCount = notificationsController.unreadCountFor(perspective);

        final filtered = allForOrg.where((item) {
          if (_selectedCategory != null && item.category != _selectedCategory) {
            return false;
          }
          if (_unreadOnly && !item.isUnread) {
            return false;
          }
          return true;
        }).toList();

        AppNotificationItem? selected;
        if (filtered.isNotEmpty) {
          selected = filtered.firstWhere(
            (n) => n.id == _selectedNotificationId,
            orElse: () => filtered.first,
          );
        }

        return SingleChildScrollView(
          padding: EdgeInsets.all(
            isMobile ? AppTokens.spaceMd : AppTokens.spaceLg,
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1240),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GlSectionHeader(
                    eyebrow: 'Workspace • Notifications',
                    title: 'Notification Centre',
                    subtitle:
                        'Operational alerts, collection manifests, recovery updates, and marketplace enquiries for ${org.name}.',
                  ),
                  const SizedBox(height: AppTokens.spaceMd),
                  Wrap(
                    spacing: 10,
                    runSpacing: 8,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      GlStatusBadge(
                        label: '$unreadCount Unread',
                        tone: unreadCount > 0
                            ? GlBadgeTone.vermilion
                            : GlBadgeTone.ivory,
                      ),
                      if (unreadCount > 0)
                        GlButton(
                          key: const Key('notif_mark_all_read_btn'),
                          label: 'Mark All Read',
                          variant: GlButtonVariant.outline,
                          icon: Icons.done_all_rounded,
                          onPressed: () {
                            notificationsController.markAllAsRead(perspective);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'All notifications marked as read.',
                                ),
                              ),
                            );
                          },
                        ),
                      if (allForOrg.isNotEmpty)
                        GlButton(
                          key: const Key('notif_clear_all_btn'),
                          label: 'Clear All',
                          variant: GlButtonVariant.ghost,
                          icon: Icons.delete_sweep_outlined,
                          onPressed: () => _confirmClearAll(context),
                        ),
                    ],
                  ),
                  const SizedBox(height: AppTokens.spaceMd),

                  // Filter Bar
                  GlCard(
                    backgroundColor: AppColors.white,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            ChoiceChip(
                              key: const Key('notif_filter_all'),
                              label: const Text('All Categories'),
                              selected: _selectedCategory == null,
                              selectedColor: AppColors.mustard,
                              onSelected: (_) =>
                                  setState(() => _selectedCategory = null),
                            ),
                            for (final cat in NotificationCategory.values)
                              ChoiceChip(
                                key: Key('notif_filter_${cat.name}'),
                                label: Text(cat.label),
                                selected: _selectedCategory == cat,
                                selectedColor: AppColors.mustard,
                                onSelected: (_) => setState(
                                  () => _selectedCategory =
                                      _selectedCategory == cat ? null : cat,
                                ),
                              ),
                            FilterChip(
                              key: const Key('notif_unread_filter'),
                              label: Text('Unread Only ($unreadCount)'),
                              selected: _unreadOnly,
                              selectedColor: AppColors.blush,
                              onSelected: (v) =>
                                  setState(() => _unreadOnly = v),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppTokens.spaceLg),

                  if (filtered.isEmpty)
                    GlCard(
                      backgroundColor: AppColors.white,
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 32),
                          child: Column(
                            children: [
                              const Icon(
                                Icons.notifications_off_outlined,
                                size: 36,
                                color: AppColors.charcoalMuted,
                              ),
                              const SizedBox(height: 10),
                              Text(
                                'No notifications match your current filters.',
                                style: AppTypography.subheading(fontSize: 18),
                              ),
                              const SizedBox(height: 8),
                              GlButton(
                                label: 'Reset Demo Notifications',
                                variant: GlButtonVariant.outline,
                                onPressed: () {
                                  notificationsController
                                      .restoreDemoNotifications();
                                  setState(() {
                                    _selectedCategory = null;
                                    _unreadOnly = false;
                                  });
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                  else if (isDesktop)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 6,
                          child: _buildList(filtered, selected),
                        ),
                        const SizedBox(width: AppTokens.spaceLg),
                        Expanded(
                          flex: 5,
                          child: selected != null
                              ? _buildDetailPanel(context, selected)
                              : const SizedBox.shrink(),
                        ),
                      ],
                    )
                  else ...[
                    _buildList(filtered, selected),
                    if (selected != null) ...[
                      const SizedBox(height: AppTokens.spaceLg),
                      _buildDetailPanel(context, selected),
                    ],
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildList(
    List<AppNotificationItem> items,
    AppNotificationItem? selected,
  ) {
    return Column(
      children: [
        for (final item in items) ...[
          GlCard(
            key: Key('notif_item_${item.id}'),
            backgroundColor: selected?.id == item.id
                ? AppColors.ivorySubtle
                : AppColors.white,
            onTap: () {
              setState(() => _selectedNotificationId = item.id);
              notificationsController.markAsRead(item.id);
            },
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: item.isUnread ? AppColors.vermilion : AppColors.ivory,
                    borderRadius: BorderRadius.circular(AppTokens.radiusSm),
                    border: Border.all(
                      color: AppColors.charcoal,
                      width: AppTokens.borderThin,
                    ),
                  ),
                  child: Icon(
                    item.category.icon,
                    size: 18,
                    color: item.isUnread ? AppColors.white : AppColors.charcoal,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 8,
                        runSpacing: 4,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          GlStatusBadge(
                            label: item.category.label,
                            tone: item.isUnread
                                ? GlBadgeTone.mustard
                                : GlBadgeTone.ivory,
                          ),
                          if (item.isUnread)
                            const GlStatusBadge(
                              label: 'Unread',
                              tone: GlBadgeTone.vermilion,
                            ),
                          Text(
                            item.timestampLabel,
                            style: AppTypography.body(
                              color: AppColors.charcoalSoft,
                            ).copyWith(fontSize: 12),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        item.title,
                        style: AppTypography.label(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item.description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.body(
                          color: AppColors.charcoalMuted,
                        ).copyWith(fontSize: 13),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  key: Key('notif_delete_${item.id}'),
                  tooltip: 'Delete notification',
                  onPressed: () {
                    notificationsController.deleteNotification(item.id);
                    if (_selectedNotificationId == item.id) {
                      setState(() => _selectedNotificationId = null);
                    }
                  },
                  icon: const Icon(
                    Icons.delete_outline,
                    size: 18,
                    color: AppColors.charcoalMuted,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
        ],
      ],
    );
  }

  Widget _buildDetailPanel(BuildContext context, AppNotificationItem item) {
    return GlCard(
      key: const Key('notif_detail_panel'),
      backgroundColor: AppColors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: [
              GlStatusBadge(
                label: item.category.label,
                tone: GlBadgeTone.mustard,
              ),
              if (item.relatedEntityId != null)
                GlStatusBadge(
                  label: 'Ref: ${item.relatedEntityId}',
                  tone: GlBadgeTone.ivory,
                ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            item.title,
            style: AppTypography.subheading(fontSize: 22),
          ),
          const SizedBox(height: 6),
          Text(
            'Received ${item.timestampLabel} • Workspace Alert',
            style: AppTypography.body(color: AppColors.charcoalMuted)
                .copyWith(fontSize: 12),
          ),
          const SizedBox(height: 14),
          const Divider(),
          const SizedBox(height: 14),
          Text(
            item.description,
            style: AppTypography.body(color: AppColors.charcoal),
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              if (item.targetRoute != null)
                GlButton(
                  key: const Key('notif_open_module_btn'),
                  label: 'Open Related Module',
                  icon: Icons.open_in_new_rounded,
                  onPressed: () {
                    notificationsController.markAsRead(item.id);
                    context.go(item.targetRoute!);
                  },
                ),
              GlButton(
                key: const Key('notif_toggle_read_btn'),
                label: item.isUnread ? 'Mark as Read' : 'Mark as Unread',
                variant: GlButtonVariant.outline,
                onPressed: () => notificationsController.toggleRead(item.id),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

