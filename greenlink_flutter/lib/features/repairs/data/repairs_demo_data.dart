import '../models/repair_models.dart';

abstract final class RepairsDemoData {
  static List<RepairRequest> initialRequests() {
    final now = DateTime.now();
    return [
      RepairRequest(
        id: 'REP-301',
        itemCategory: RepairItemCategory.computers,
        itemName: 'ThinkPad T14 Work Laptop',
        description: '3-year-old laptop used for remote work.',
        problemNeeded: 'Battery drains within 30 minutes & USB-C port loose.',
        serviceAddress: '14, 12th Main, Indiranagar, Bengaluru',
        preferredServiceDate: now.add(const Duration(days: 1)),
        contactDetails: '+91 98450 11223',
        status: RepairRequestStatus.quotationProvided,
        assignedRepairOrgId: 'org-demo-repair',
        assignedRepairOrgName: 'CircuitRestore Labs',
        quotation: const RepairQuotation(
          amountInr: 2850,
          summary: 'OEM replacement battery cell + USB-C daughterboard reflow.',
          estimatedDays: 2,
          providedByOrgName: 'CircuitRestore Labs',
        ),
        createdAt: now.subtract(const Duration(days: 1)),
        history: [
          RepairStatusHistory(
            status: RepairRequestStatus.submitted,
            timestamp: now.subtract(const Duration(days: 1)),
            actorName: 'Indiranagar Household',
            note: 'Repair request submitted (Demo).',
          ),
          RepairStatusHistory(
            status: RepairRequestStatus.repairPartnerAssigned,
            timestamp: now.subtract(const Duration(hours: 18)),
            actorName: 'GreenLink Dispatch',
            note: 'Assigned to ReLoop Care & Repair Hub.',
          ),
          RepairStatusHistory(
            status: RepairRequestStatus.quotationProvided,
            timestamp: now.subtract(const Duration(hours: 4)),
            actorName: 'ReLoop Care & Repair Hub',
            note: 'Diagnostic quotation ₹2,850 shared for approval.',
          ),
        ],
      ),
      RepairRequest(
        id: 'REP-298',
        itemCategory: RepairItemCategory.appliances,
        itemName: 'Microwave Convection Oven',
        description: '',
        problemNeeded: 'Turntable motor not spinning; heating works normally.',
        serviceAddress: '14, 12th Main, Indiranagar, Bengaluru',
        preferredServiceDate: now.subtract(const Duration(days: 5)),
        contactDetails: '+91 98450 11223',
        status: RepairRequestStatus.repairInProgress,
        assignedRepairOrgId: 'org-other-repair',
        assignedRepairOrgName: 'FixForward Appliance Guild',
        quotation: const RepairQuotation(
          amountInr: 950,
          summary: 'Synchronous turntable motor replacement + safety test.',
          estimatedDays: 1,
          providedByOrgName: 'FixForward Appliance Guild',
          accepted: true,
        ),
        createdAt: now.subtract(const Duration(days: 6)),
        history: [
          RepairStatusHistory(
            status: RepairRequestStatus.submitted,
            timestamp: now.subtract(const Duration(days: 6)),
            actorName: 'Indiranagar Household',
            note: 'Repair request submitted (Demo).',
          ),
          RepairStatusHistory(
            status: RepairRequestStatus.approvedByCustomer,
            timestamp: now.subtract(const Duration(days: 3)),
            actorName: 'Indiranagar Household',
            note: 'Quotation ₹950 approved by customer.',
          ),
          RepairStatusHistory(
            status: RepairRequestStatus.repairInProgress,
            timestamp: now.subtract(const Duration(days: 1)),
            actorName: 'FixForward Appliance Guild',
            note: 'Motor replacement underway.',
          ),
        ],
      ),
    ];
  }
}

