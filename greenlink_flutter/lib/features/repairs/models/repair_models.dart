import '../../../shared/widgets/gl_image_picker_field.dart';

enum RepairItemCategory {
  electronics('Electronics'),
  furniture('Furniture'),
  appliances('Appliances'),
  mobilePhones('Mobile Phones'),
  computers('Computers'),
  other('Other');

  final String label;
  const RepairItemCategory(this.label);
}

enum RepairRequestStatus {
  submitted('Submitted'),
  awaitingAssignment('Awaiting Assignment'),
  repairPartnerAssigned('Repair Partner Assigned'),
  inspectionRequired('Inspection Required'),
  quotationProvided('Quotation Provided'),
  approvedByCustomer('Approved by Customer'),
  repairInProgress('Repair In Progress'),
  repairCompleted('Repair Completed'),
  returnedToCustomer('Returned to Customer'),
  cancelled('Cancelled');

  final String label;
  const RepairRequestStatus(this.label);
}

class RepairQuotation {
  final int amountInr;
  final String summary;
  final int estimatedDays;
  final String providedByOrgName;
  final bool? accepted;

  const RepairQuotation({
    required this.amountInr,
    required this.summary,
    required this.estimatedDays,
    required this.providedByOrgName,
    this.accepted,
  });

  RepairQuotation copyWith({bool? accepted}) {
    return RepairQuotation(
      amountInr: amountInr,
      summary: summary,
      estimatedDays: estimatedDays,
      providedByOrgName: providedByOrgName,
      accepted: accepted ?? this.accepted,
    );
  }
}

class RepairStatusHistory {
  final RepairRequestStatus status;
  final DateTime timestamp;
  final String actorName;
  final String note;

  const RepairStatusHistory({
    required this.status,
    required this.timestamp,
    required this.actorName,
    required this.note,
  });
}

class RepairRequest {
  final String id;
  final RepairItemCategory itemCategory;
  final String itemName;
  final String description;
  final String problemNeeded;
  final GlPickedImage? photo;
  final String serviceAddress;
  final DateTime preferredServiceDate;
  final String contactDetails;
  final RepairRequestStatus status;
  final String? assignedRepairOrgId;
  final String? assignedRepairOrgName;
  final RepairQuotation? quotation;
  final DateTime createdAt;
  final List<RepairStatusHistory> history;

  const RepairRequest({
    required this.id,
    required this.itemCategory,
    required this.itemName,
    required this.description,
    required this.problemNeeded,
    this.photo,
    required this.serviceAddress,
    required this.preferredServiceDate,
    required this.contactDetails,
    required this.status,
    this.assignedRepairOrgId,
    this.assignedRepairOrgName,
    this.quotation,
    required this.createdAt,
    required this.history,
  });

  RepairRequest copyWith({
    RepairRequestStatus? status,
    String? assignedRepairOrgId,
    String? assignedRepairOrgName,
    RepairQuotation? quotation,
    List<RepairStatusHistory>? history,
  }) {
    return RepairRequest(
      id: id,
      itemCategory: itemCategory,
      itemName: itemName,
      description: description,
      problemNeeded: problemNeeded,
      photo: photo,
      serviceAddress: serviceAddress,
      preferredServiceDate: preferredServiceDate,
      contactDetails: contactDetails,
      status: status ?? this.status,
      assignedRepairOrgId: assignedRepairOrgId ?? this.assignedRepairOrgId,
      assignedRepairOrgName:
          assignedRepairOrgName ?? this.assignedRepairOrgName,
      quotation: quotation ?? this.quotation,
      createdAt: createdAt,
      history: history ?? this.history,
    );
  }
}

