import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../models/business_model_models.dart';

/// Structured mock data for the GreenLink Business Model page.
abstract final class BusinessModelData {
  static const List<RevenueStreamModel> revenueStreams = [
    RevenueStreamModel(
      id: 'collection-fees',
      number: '01',
      name: 'Collection Booking Fees',
      description:
          'Coordination fee for matching material providers with verified collection partners and issuing chain-of-custody manifests.',
      whoPays: 'Material Providers / Requesting Organisations',
      mechanism: 'Per completed request',
      proposedPricing: 'Proposed: ₹50 / request (illustrative)',
      icon: Icons.local_shipping_outlined,
      accentColor: AppColors.vermilion,
      isFeatured: true,
    ),
    RevenueStreamModel(
      id: 'processing-fees',
      number: '02',
      name: 'Processing & Segregation Fees',
      description:
          'Platform service charge for coordinating intake weighing, contamination checks, and fraction-level segregation workflows.',
      whoPays: 'Segregation & Processing Organisations',
      mechanism: 'Per service',
      proposedPricing: 'Proposed: ₹200 / service (illustrative)',
      icon: Icons.hub_outlined,
      accentColor: AppColors.mustard,
    ),
    RevenueStreamModel(
      id: 'repair-commissions',
      number: '03',
      name: 'Repair & Refurbishment Commissions',
      description:
          'Commission earned on verified repair bookings and refurbished equipment transactions that extend hardware lifespan.',
      whoPays: 'Repairers & Refurbishment Partners',
      mechanism: 'Percentage commission',
      proposedPricing: 'Illustrative: 5–10% per transaction',
      icon: Icons.build_outlined,
      accentColor: AppColors.rose,
      isFeatured: true,
    ),
    RevenueStreamModel(
      id: 'marketplace-commissions',
      number: '04',
      name: 'Recovered Material Marketplace Commission',
      description:
          'Transaction commission on recovered metals, polymers, cullet, timber, and crumb rubber exchanged via GreenLink.',
      whoPays: 'Material Sellers / Recovery Partners',
      mechanism: 'Percentage commission',
      proposedPricing: 'Illustrative: 2–5% of transaction value',
      icon: Icons.storefront_outlined,
      accentColor: AppColors.vermilion,
    ),
    RevenueStreamModel(
      id: 'b2b-procurement',
      number: '05',
      name: 'B2B Procurement & Supply Fees',
      description:
          'Facilitation fee for structured bulk feedstock contracts between verified recyclers and industrial manufacturers.',
      whoPays: 'Manufacturers & Bulk Material Buyers',
      mechanism: 'Per transaction',
      proposedPricing: 'Proposed: Custom contract / per-lot fee',
      icon: Icons.handshake_outlined,
      accentColor: AppColors.charcoal,
    ),
    RevenueStreamModel(
      id: 'subscriptions',
      number: '06',
      name: 'Organisation Subscriptions',
      description:
          'Predictable recurring SaaS plans unlocking higher listing capacity, priority partner discovery, and operational analytics.',
      whoPays: 'Partner & Buyer Organisations',
      mechanism: 'Monthly / annual SaaS tier',
      proposedPricing: 'Proposed: ₹0 / ₹999 mo / Custom',
      icon: Icons.workspace_premium_outlined,
      accentColor: AppColors.mustard,
    ),
    RevenueStreamModel(
      id: 'traceability-reports',
      number: '07',
      name: 'Sustainability & Traceability Reports',
      description:
          'Audit-ready chain-of-custody, diversion weight, and EPR/ESG compliance documentation generated from platform logs.',
      whoPays: 'Enterprise Providers & Manufacturers',
      mechanism: 'Per report / annual plan',
      proposedPricing: 'Proposed: Per-report or annual add-on',
      icon: Icons.verified_outlined,
      accentColor: AppColors.rose,
    ),
    RevenueStreamModel(
      id: 'featured-listings',
      number: '08',
      name: 'Featured Listings & Promotions',
      description:
          'Optional promoted placement for high-volume material lots and priority visibility in Map Explorer discovery.',
      whoPays: 'Sellers & Service Partners',
      mechanism: 'Per promotion',
      proposedPricing: 'Proposed: Per-promotion campaign',
      icon: Icons.campaign_outlined,
      accentColor: AppColors.blush,
    ),
  ];

  static const List<SubscriptionPlanModel> subscriptionPlans = [
    SubscriptionPlanModel(
      id: 'starter',
      name: 'STARTER',
      priceLabel: '₹0',
      billingPeriod: '/month (Proposed)',
      tagline: 'Entry access for emerging providers and local partners.',
      features: [
        'Basic organisation registration',
        'Limited active material listings',
        'Standard marketplace access',
        'Basic collection request tracking',
      ],
      isRecommended: false,
      ctaLabel: 'Preview Starter (Demo)',
      accentColor: AppColors.ivory,
    ),
    SubscriptionPlanModel(
      id: 'professional',
      name: 'PROFESSIONAL',
      priceLabel: '₹999',
      billingPeriod: '/month (Proposed)',
      tagline: 'Built for active recovery facilities, repairers, and buyers.',
      features: [
        'Higher listing & batch limits',
        'Priority discovery in Map Explorer',
        'Business & recovery yield analytics',
        'Exportable operational reports',
      ],
      isRecommended: true,
      ctaLabel: 'Preview Professional (Demo)',
      accentColor: AppColors.vermilion,
    ),
    SubscriptionPlanModel(
      id: 'enterprise',
      name: 'ENTERPRISE',
      priceLabel: 'Custom',
      billingPeriod: 'Pricing (Proposed)',
      tagline: 'Multi-facility coordination for industrial-scale networks.',
      features: [
        'Multi-location facility support',
        'Bulk B2B procurement workflows',
        'Advanced ESG & traceability analytics',
        'Custom compliance reports & API access',
      ],
      isRecommended: false,
      ctaLabel: 'Request Demo Walkthrough',
      accentColor: AppColors.charcoal,
    ),
  ];

  static const List<LifecycleStageModel> lifecycleStages = [
    LifecycleStageModel(
      id: 'listed',
      stepNumber: '01',
      title: 'Material Listed',
      subtitle: 'Supply Intake',
      activity:
          'Material providers log discarded electronics, auto parts, tyres, wood, or glass with weight, condition, and pickup location.',
      stakeholders: ['Material Providers'],
      revenueOpportunity: 'Featured Listings & Starter/Pro Subscriptions',
      whoPays: 'Material Providers / Organisations',
      accentColor: AppColors.vermilion,
      icon: Icons.inventory_2_outlined,
    ),
    LifecycleStageModel(
      id: 'collection',
      stepNumber: '02',
      title: 'Collection',
      subtitle: 'First-Mile Dispatch',
      activity:
          'Geo-matched collection partners accept pickup manifests and transport materials under tracked chain-of-custody.',
      stakeholders: ['Material Providers', 'Collection Partners'],
      revenueOpportunity: 'Collection Booking Fees (per completed request)',
      whoPays: 'Material Providers / Requesting Organisations',
      accentColor: AppColors.mustard,
      icon: Icons.local_shipping_outlined,
    ),
    LifecycleStageModel(
      id: 'processing',
      stepNumber: '03',
      title: 'Processing & Recovery',
      subtitle: 'Segregation & Triage',
      activity:
          'Segregation organisations weigh, grade, and route each batch based on condition—repairable units branch away from raw recycling.',
      stakeholders: ['Segregation Organisations', 'Dismantlers'],
      revenueOpportunity: 'Processing & Segregation Fees (per service)',
      whoPays: 'Segregation & Processing Organisations',
      branchNote:
          'Branching Decision: Functional units route to Repair/Refurbishment; non-functional units route to Dismantling/Recycling.',
      accentColor: AppColors.rose,
      icon: Icons.alt_route_rounded,
    ),
    LifecycleStageModel(
      id: 'refurbish-recycle',
      stepNumber: '04',
      title: 'Refurbishment / Recycling',
      subtitle: 'Branching Value Paths',
      activity:
          'Branch A: Repairers & refurbishers restore working devices. Branch B: Dismantlers & recyclers extract metals, glass cullet, polymers, and rubber.',
      stakeholders: [
        'Repairers',
        'Refurbishers',
        'Dismantlers',
        'Recyclers',
      ],
      revenueOpportunity:
          'Repair & Refurbishment Commissions (5–10% illustrative)',
      whoPays: 'Repairers & Refurbishment Partners',
      branchNote:
          'Not every material is recycled—reusable assets retain higher value through repair before material breakdown.',
      accentColor: AppColors.blush,
      icon: Icons.build_circle_outlined,
    ),
    LifecycleStageModel(
      id: 'marketplace',
      stepNumber: '05',
      title: 'Material Marketplace',
      subtitle: 'Verified Secondary Lots',
      activity:
          'Recovered feedstock and refurbished units are published with grade, quantity, origin, and indicative pricing.',
      stakeholders: ['Recyclers', 'Refurbishers', 'Material Buyers'],
      revenueOpportunity:
          'Marketplace Commissions (2–5% illustrative) + Featured Listings',
      whoPays: 'Sellers & Recovery Partners',
      accentColor: AppColors.vermilion,
      icon: Icons.storefront_outlined,
    ),
    LifecycleStageModel(
      id: 'buyer',
      stepNumber: '06',
      title: 'Buyer / Manufacturer',
      subtitle: 'Circular Reuse',
      activity:
          'Manufacturers and buyers procure traceable secondary raw materials and receive compliance & sustainability documentation.',
      stakeholders: ['Manufacturers', 'Material Buyers'],
      revenueOpportunity:
          'B2B Procurement Fees + Sustainability & Traceability Reports',
      whoPays: 'Manufacturers & Bulk Material Buyers',
      accentColor: AppColors.charcoal,
      icon: Icons.precision_manufacturing_outlined,
    ),
  ];
}

