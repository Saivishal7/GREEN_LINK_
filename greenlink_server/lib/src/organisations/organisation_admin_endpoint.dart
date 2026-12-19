import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'organisation_service.dart';

/// Admin-only endpoint for reviewing and verifying organisations.
class OrganisationAdminEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  @override
  Set<Scope> get requiredScopes => {Scope.admin};

  /// Lists organisations filtered by [status] (defaults to `pending`).
  Future<List<Organisation>> listOrganisations(
    Session session, {
    VerificationStatus status = VerificationStatus.pending,
  }) {
    return OrganisationService.listOrganisationsForAdmin(
      session,
      status: status,
    );
  }

  /// Verifies or rejects an organisation.
  Future<Organisation> verifyOrganisation(
    Session session, {
    required int organisationId,
    required VerificationStatus decision,
    String? verificationNotes,
  }) {
    return OrganisationService.verifyOrganisation(
      session,
      organisationId: organisationId,
      decision: decision,
      verificationNotes: verificationNotes,
    );
  }
}
