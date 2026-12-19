import 'package:flutter/material.dart';

import '../../../shared/widgets/widgets.dart';

/// Operational summary metric tailored to an organisation's capabilities.
class DashboardMetricItem {
  final String id;
  final String label;
  final String value;
  final String deltaLabel;
  final IconData icon;
  final Color accentColor;
  final String capabilityTag;

  const DashboardMetricItem({
    required this.id,
    required this.label,
    required this.value,
    required this.deltaLabel,
    required this.icon,
    required this.accentColor,
    required this.capabilityTag,
  });
}

/// Quick action button configuration for the operational dashboard.
class DashboardQuickAction {
  final String id;
  final String label;
  final String subtitle;
  final IconData icon;
  final String? targetRoute;
  final String? demoFeedbackMessage;

  const DashboardQuickAction({
    required this.id,
    required this.label,
    required this.subtitle,
    required this.icon,
    this.targetRoute,
    this.demoFeedbackMessage,
  });
}

/// Operational activity log entry with category filter support.
class DashboardActivityItem {
  final String id;
  final String title;
  final String detail;
  final String timestamp;
  final String category; // 'All', 'Collection', 'Segregation', 'Recovery', 'Marketplace', 'Admin'
  final String statusLabel;
  final GlBadgeTone statusTone;

  const DashboardActivityItem({
    required this.id,
    required this.title,
    required this.detail,
    required this.timestamp,
    required this.category,
    required this.statusLabel,
    required this.statusTone,
  });
}

/// A single row inside a capability-specific operational module.
class CapabilityRecordItem {
  final String code;
  final String title;
  final String subtitle;
  final String metric;
  final String statusLabel;
  final GlBadgeTone statusTone;

  const CapabilityRecordItem({
    required this.code,
    required this.title,
    required this.subtitle,
    required this.metric,
    required this.statusLabel,
    required this.statusTone,
  });
}

/// Capability-specific operational module rendered when the active
/// organisation holds that capability.
class CapabilityModuleData {
  final String id;
  final String capabilityName;
  final String eyebrow;
  final String title;
  final String summary;
  final Color accentColor;
  final List<CapabilityRecordItem> records;
  final String actionLabel;
  final String targetRoute;

  const CapabilityModuleData({
    required this.id,
    required this.capabilityName,
    required this.eyebrow,
    required this.title,
    required this.summary,
    required this.accentColor,
    required this.records,
    required this.actionLabel,
    required this.targetRoute,
  });
}

/// Chart period options for operational insights.
enum OperationalChartPeriod {
  days7('7D'),
  days30('30D'),
  days90('90D');

  final String label;
  const OperationalChartPeriod(this.label);
}

/// Single bar/point in the operational material flow chart.
class OperationalFlowPoint {
  final String label;
  final double primaryValue;
  final double secondaryValue;

  const OperationalFlowPoint({
    required this.label,
    required this.primaryValue,
    required this.secondaryValue,
  });
}

