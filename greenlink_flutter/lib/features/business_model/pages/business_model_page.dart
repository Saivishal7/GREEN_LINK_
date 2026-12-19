import 'package:flutter/material.dart';

import '../widgets/business_impact_section.dart';
import '../widgets/business_model_hero.dart';
import '../widgets/revenue_estimator.dart';
import '../widgets/revenue_lifecycle.dart';
import '../widgets/revenue_stream_section.dart';
import '../widgets/subscription_plans.dart';

/// GreenLink Business Model & Revenue Estimator page (/business-model).
class BusinessModelPage extends StatefulWidget {
  const BusinessModelPage({super.key});

  @override
  State<BusinessModelPage> createState() => _BusinessModelPageState();
}

class _BusinessModelPageState extends State<BusinessModelPage> {
  final _streamsKey = GlobalKey();
  final _estimatorKey = GlobalKey();

  void _scrollTo(GlobalKey key) {
    final target = key.currentContext;
    if (target == null) return;
    Scrollable.ensureVisible(
      target,
      duration: const Duration(milliseconds: 450),
      curve: Curves.easeInOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          BusinessModelHero(
            onExploreStreams: () => _scrollTo(_streamsKey),
            onJumpToEstimator: () => _scrollTo(_estimatorKey),
          ),
          KeyedSubtree(
            key: _streamsKey,
            child: const RevenueStreamSection(),
          ),
          const SubscriptionPlansSection(),
          const RevenueLifecycleSection(),
          KeyedSubtree(
            key: _estimatorKey,
            child: const RevenueEstimatorSection(),
          ),
          const BusinessImpactSection(),
        ],
      ),
    );
  }
}

