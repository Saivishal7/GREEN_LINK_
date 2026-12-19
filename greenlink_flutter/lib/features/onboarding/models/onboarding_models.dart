import 'package:flutter/material.dart';

/// All supported GreenLink organisation capabilities.
///
/// An organisation may select any combination of capabilities simultaneously.
enum OrganisationCapabilityOption {
  materialProvider(
    label: 'Material Provider',
    description: 'Supplies discarded electronics, tyres, wood, glass, or auto parts.',
    icon: Icons.inventory_2_outlined,
  ),
  collection(
    label: 'Collection',
    description: 'Operates first-mile pickup fleets and chain-of-custody transport.',
    icon: Icons.local_shipping_outlined,
  ),
  segregation(
    label: 'Segregation',
    description: 'Grades, weighs, and separates incoming batches into clean fractions.',
    icon: Icons.hub_outlined,
  ),
  repair(
    label: 'Repair',
    description: 'Diagnoses and restores functional hardware components.',
    icon: Icons.build_outlined,
  ),
  refurbishment(
    label: 'Refurbishment',
    description: 'Tests, certifies, and reconditions assemblies for reuse.',
    icon: Icons.verified_outlined,
  ),
  dismantling(
    label: 'Dismantling',
    description: 'Safely disassembles complex equipment and isolates hazards.',
    icon: Icons.handyman_outlined,
  ),
  recycling(
    label: 'Recycling',
    description: 'Processes recovered streams into secondary raw materials.',
    icon: Icons.recycling_rounded,
  ),
  manufacturing(
    label: 'Manufacturing',
    description: 'Uses recovered feedstock in industrial production lines.',
    icon: Icons.precision_manufacturing_outlined,
  ),
  materialBuying(
    label: 'Material Buying',
    description: 'Procures verified recovered lots through the marketplace.',
    icon: Icons.storefront_outlined,
  );

  final String label;
  final String description;
  final IconData icon;

  const OrganisationCapabilityOption({
    required this.label,
    required this.description,
    required this.icon,
  });
}

