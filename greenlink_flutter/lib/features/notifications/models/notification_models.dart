import 'package:flutter/material.dart';

import '../../demo/models/demo_persona.dart';

/// All 8 notification categories across the GreenLink circular economy platform.
enum NotificationCategory {
  collectionUpdates(
    label: 'Collection Updates',
    icon: Icons.local_shipping_outlined,
  ),
  assignmentNotifications(
    label: 'Assignment Notifications',
    icon: Icons.assignment_ind_outlined,
  ),
  recoveryUpdates(
    label: 'Recovery Updates',
    icon: Icons.recycling_rounded,
  ),
  marketplaceEnquiries(
    label: 'Marketplace Enquiries',
    icon: Icons.mark_chat_unread_outlined,
  ),
  purchaseRequests(
    label: 'Purchase Requests',
    icon: Icons.shopping_bag_outlined,
  ),
  organisationInvitations(
    label: 'Organisation Invitations',
    icon: Icons.group_add_outlined,
  ),
  verificationUpdates(
    label: 'Verification Updates',
    icon: Icons.verified_user_outlined,
  ),
  platformAnnouncements(
    label: 'Platform Announcements',
    icon: Icons.campaign_outlined,
  );

  final String label;
  final IconData icon;

  const NotificationCategory({
    required this.label,
    required this.icon,
  });
}

/// Deterministic notification item for Demo Mode and future Serverpod sync.
class AppNotificationItem {
  final String id;
  final String title;
  final String description;
  final NotificationCategory category;
  final String timestampLabel;
  final bool isUnread;
  final String? relatedEntityId;
  final String? targetRoute;
  final Set<DemoStakeholderPerspective> relevantPerspectives;

  const AppNotificationItem({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.timestampLabel,
    this.isUnread = true,
    this.relatedEntityId,
    this.targetRoute,
    this.relevantPerspectives = const {},
  });

  bool appliesTo(DemoStakeholderPerspective perspective) {
    return relevantPerspectives.isEmpty ||
        relevantPerspectives.contains(perspective);
  }

  AppNotificationItem copyWith({bool? isUnread}) {
    return AppNotificationItem(
      id: id,
      title: title,
      description: description,
      category: category,
      timestampLabel: timestampLabel,
      isUnread: isUnread ?? this.isUnread,
      relatedEntityId: relatedEntityId,
      targetRoute: targetRoute,
      relevantPerspectives: relevantPerspectives,
    );
  }
}

