import 'package:greenlink_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart' hide UserProfile;
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod(
    'Given Phase 1 GreenLink foundation',
    (sessionBuilder, endpoints) {
      final session = sessionBuilder.build();

      Future<(AuthUser, TestSessionBuilder)> createAuthedUser({
        Set<Scope> scopes = const {},
      }) async {
        final authUser = await AuthUser.db.insertRow(
          session,
          AuthUser(
            scopeNames: scopes.map((s) => s.name).whereType<String>().toSet(),
          ),
        );
        final authed = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            authUser.id.toString(),
            scopes,
          ),
        );
        return (authUser, authed);
      }

      test(
        'when unauthenticated user calls createProfile then throws ServerpodUnauthenticatedException',
        () async {
          final unauthed = sessionBuilder.copyWith(
            authentication: AuthenticationOverride.unauthenticated(),
          );
          await expectLater(
            endpoints.userProfile.createProfile(unauthed),
            throwsA(isA<ServerpodUnauthenticatedException>()),
          );
        },
      );

      test(
        'when authenticated user creates and updates profile then succeeds and rejects duplicate',
        () async {
          final (authUser, authed) = await createAuthedUser();

          final created = await endpoints.userProfile.createProfile(
            authed,
            phone: '+91-9876543210',
            preferredMode: 'individual',
          );
          expect(created.id, isNotNull);
          expect(created.authUserId, equals(authUser.id));
          expect(created.phone, equals('+91-9876543210'));
          expect(created.preferredMode, equals('individual'));
          expect(created.isActive, isTrue);

          final updated = await endpoints.userProfile.updateMyProfile(
            authed,
            preferredMode: 'organisation',
          );
          expect(updated.preferredMode, equals('organisation'));

          await expectLater(
            endpoints.userProfile.createProfile(authed),
            throwsA(
              isA<GreenLinkException>().having(
                (e) => e.code,
                'code',
                ErrorCode.conflict,
              ),
            ),
          );
        },
      );

      test(
        'when user registers organisation, assigns capabilities, materials, locations, and admin verifies then all relationships persist',
        () async {
          final (_, ownerAuthed) = await createAuthedUser();
          final (_, memberAuthed) = await createAuthedUser();
          final (_, outsiderAuthed) = await createAuthedUser();
          final (_, adminAuthed) = await createAuthedUser(
            scopes: {Scope.admin},
          );

          final ownerProfile = await endpoints.userProfile.createProfile(
            ownerAuthed,
          );
          final memberProfile = await endpoints.userProfile.createProfile(
            memberAuthed,
          );
          await endpoints.userProfile.createProfile(outsiderAuthed);
          final adminProfile = await endpoints.userProfile.createProfile(
            adminAuthed,
          );

          // 1. Register organisation -> pending + owner membership created.
          final org = await endpoints.organisation.createOrganisation(
            ownerAuthed,
            name: 'EcoCycle Recovery Pvt Ltd',
            organisationType: OrganisationType.partner,
            contactEmail: 'ops@ecocycle.example.com',
            registrationNumber: 'REG-ECO-001',
          );
          expect(org.id, isNotNull);
          expect(org.verificationStatus, equals(VerificationStatus.pending));
          expect(org.createdById, equals(ownerProfile.id));

          final myOrgs = await endpoints.organisation.listMyOrganisations(
            ownerAuthed,
          );
          expect(myOrgs.map((o) => o.id), contains(org.id));

          // 2. Outsider cannot view unverified organisation.
          await expectLater(
            endpoints.organisation.getOrganisation(outsiderAuthed, org.id!),
            throwsA(
              isA<GreenLinkException>().having(
                (e) => e.code,
                'code',
                ErrorCode.forbidden,
              ),
            ),
          );

          // 3. Add member as regular member; member cannot assign capabilities.
          final addedMember = await endpoints.organisation.addMember(
            ownerAuthed,
            organisationId: org.id!,
            targetUserProfileId: memberProfile.id!,
            role: OrganisationRole.member,
          );
          expect(addedMember.role, equals(OrganisationRole.member));

          await expectLater(
            endpoints.organisation.assignCapability(
              memberAuthed,
              organisationId: org.id!,
              capability: CapabilityType.collection,
            ),
            throwsA(
              isA<GreenLinkException>().having(
                (e) => e.code,
                'code',
                ErrorCode.forbidden,
              ),
            ),
          );

          // 4. Owner assigns multiple capabilities and materials.
          final cap1 = await endpoints.organisation.assignCapability(
            ownerAuthed,
            organisationId: org.id!,
            capability: CapabilityType.collection,
          );
          final cap2 = await endpoints.organisation.assignCapability(
            ownerAuthed,
            organisationId: org.id!,
            capability: CapabilityType.segregation,
          );
          final cap3 = await endpoints.organisation.assignCapability(
            ownerAuthed,
            organisationId: org.id!,
            capability: CapabilityType.recycling,
          );
          expect(cap1.capability, equals(CapabilityType.collection));
          expect(cap2.capability, equals(CapabilityType.segregation));
          expect(cap3.capability, equals(CapabilityType.recycling));

          final mat1 = await endpoints.organisation.assignMaterial(
            ownerAuthed,
            organisationId: org.id!,
            materialCategory: MaterialCategory.eWaste,
          );
          final mat2 = await endpoints.organisation.assignMaterial(
            ownerAuthed,
            organisationId: org.id!,
            materialCategory: MaterialCategory.plastic,
          );
          expect(mat1.materialCategory, equals(MaterialCategory.eWaste));
          expect(mat2.materialCategory, equals(MaterialCategory.plastic));

          // 5. Add locations and verify primary flag switching.
          final loc1 = await endpoints.organisation.addLocation(
            ownerAuthed,
            organisationId: org.id!,
            label: 'HQ',
            locationType: LocationType.headquarters,
            addressLine1: '100 Green Park',
            city: 'Bengaluru',
            state: 'Karnataka',
            postalCode: '560001',
            country: 'India',
            latitude: 12.9716,
            longitude: 77.5946,
            isPrimary: true,
          );
          expect(loc1.isPrimary, isTrue);

          final loc2 = await endpoints.organisation.addLocation(
            ownerAuthed,
            organisationId: org.id!,
            label: 'Sorting Hub North',
            locationType: LocationType.sortingFacility,
            addressLine1: '42 Industrial Estate',
            city: 'Bengaluru',
            state: 'Karnataka',
            postalCode: '560058',
            country: 'India',
            latitude: 13.0285,
            longitude: 77.5197,
            serviceRadiusKm: 35.0,
            isPrimary: true,
          );
          expect(loc2.isPrimary, isTrue);

          final locations = await endpoints.organisation.listLocations(
            ownerAuthed,
            org.id!,
          );
          expect(locations, hasLength(2));
          final refreshedLoc1 = locations.firstWhere((l) => l.id == loc1.id);
          expect(refreshedLoc1.isPrimary, isFalse);

          // 6. Non-admin cannot verify organisation.
          await expectLater(
            endpoints.organisationAdmin.verifyOrganisation(
              ownerAuthed,
              organisationId: org.id!,
              decision: VerificationStatus.verified,
            ),
            throwsA(isA<ServerpodInsufficientAccessException>()),
          );

          // 7. Admin verifies organisation -> becomes visible to outsider.
          final verifiedOrg = await endpoints.organisationAdmin
              .verifyOrganisation(
                adminAuthed,
                organisationId: org.id!,
                decision: VerificationStatus.verified,
                verificationNotes: 'Documents verified.',
              );
          expect(
            verifiedOrg.verificationStatus,
            equals(VerificationStatus.verified),
          );
          expect(verifiedOrg.verifiedById, equals(adminProfile.id));
          expect(verifiedOrg.verifiedAt, isNotNull);

          final fullOrg = await endpoints.organisation.getOrganisation(
            outsiderAuthed,
            org.id!,
          );
          expect(fullOrg.capabilities, hasLength(3));
          expect(fullOrg.materials, hasLength(2));
          expect(fullOrg.locations, hasLength(2));

          // 8. Cannot remove the last active owner.
          await expectLater(
            endpoints.organisation.removeMember(
              ownerAuthed,
              organisationId: org.id!,
              targetUserProfileId: ownerProfile.id!,
            ),
            throwsA(
              isA<GreenLinkException>().having(
                (e) => e.code,
                'code',
                ErrorCode.validationError,
              ),
            ),
          );
        },
      );
    },
    rollbackDatabase: RollbackDatabase.disabled,
  );
}
