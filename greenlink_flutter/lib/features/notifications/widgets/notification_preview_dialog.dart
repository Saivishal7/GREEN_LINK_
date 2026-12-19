import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_routes.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../theme/app_typography.dart';
import '../../demo/demo_session_controller.dart';
import '../services/notifications_controller.dart';

/// Quick notification preview dialog triggered from the AppShell top bar.
class NotificationPreviewDialog extends StatelessWidget {
  const NotificationPreviewDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([
        demoSessionController,
        notificationsController,
      ]),
      builder: (context, _) {
        final perspective = demoSessionController.activePerspective;
        final items = notificationsController.notificationsFor(perspective);
        final unread = notificationsController.unreadCountFor(perspective);
        final previewItems = items.take(4).toList();

        return Dialog(
          key: const Key('notification_preview_dialog'),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: Padding(
              padding: const EdgeInsets.all(AppTokens.spaceLg),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Wrap(
                          spacing: 8,
                          runSpacing: 6,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            Text(
                              'Notifications',
                              style: AppTypography.subheading(fontSize: 22),
                            ),
                            GlStatusBadge(
                              label: '$unread Unread',
                              tone: unread > 0
                                  ? GlBadgeTone.vermilion
                                  : GlBadgeTone.ivory,
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.close, color: AppColors.charcoal),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Active: ${demoSessionController.activeOrganisation.name}',
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.body(color: AppColors.charcoalMuted)
                        .copyWith(fontSize: 12),
                  ),
                  const SizedBox(height: 8),
                  const Divider(),
                  if (previewItems.isEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      child: Text(
                        'No notifications for this organisation perspective.',
                        style: AppTypography.body(
                          color: AppColors.charcoalMuted,
                        ),
                      ),
                    )
                  else
                    for (final item in previewItems) ...[
                      InkWell(
                        onTap: () {
                          notificationsController.markAsRead(item.id);
                          Navigator.of(context).pop();
                          context.go(
                            item.targetRoute ?? AppRoutes.notifications,
                          );
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 8,
                                height: 8,
                                margin: const EdgeInsets.only(top: 6, right: 10),
                                decoration: BoxDecoration(
                                  color: item.isUnread
                                      ? AppColors.vermilion
                                      : AppColors.borderSubtle,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item.title,
                                      style: AppTypography.label(
                                        fontSize: 14,
                                        fontWeight: item.isUnread
                                            ? FontWeight.w700
                                            : FontWeight.w500,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      item.description,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: AppTypography.body(
                                        color: AppColors.charcoalMuted,
                                      ).copyWith(fontSize: 12),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                item.timestampLabel,
                                style: AppTypography.body(
                                  color: AppColors.charcoalSoft,
                                ).copyWith(fontSize: 12.5),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const Divider(color: AppColors.borderSubtle),
                    ],
                  const SizedBox(height: AppTokens.spaceSm),
                  Wrap(
                    spacing: 10,
                    runSpacing: 8,
                    alignment: WrapAlignment.spaceBetween,
                    children: [
                      if (unread > 0)
                        GlButton(
                          key: const Key('preview_mark_all_read_btn'),
                          label: 'Mark All Read',
                          variant: GlButtonVariant.outline,
                          onPressed: () {
                            notificationsController.markAllAsRead(perspective);
                          },
                        ),
                      GlButton(
                        key: const Key('view_all_notifications_btn'),
                        label: 'View All Notifications',
                        icon: Icons.arrow_forward_rounded,
                        onPressed: () {
                          Navigator.of(context).pop();
                          context.go(AppRoutes.notifications);
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

