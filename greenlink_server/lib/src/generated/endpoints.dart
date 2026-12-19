/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:greenlink_server/src/generated/shared/models/capability_type.dart'
    as _ib26r4d3;
import 'package:greenlink_server/src/generated/shared/models/location_type.dart'
    as _iip3k6p6;
import 'package:greenlink_server/src/generated/shared/models/material_category.dart'
    as _ir9i0irv;
import 'package:greenlink_server/src/generated/shared/models/organisation_role.dart'
    as _ij34ow9o;
import 'package:greenlink_server/src/generated/shared/models/organisation_type.dart'
    as _ix5zos93;
import 'package:greenlink_server/src/generated/shared/models/verification_status.dart'
    as _ijj17tio;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import '../auth/email_idp_endpoint.dart' as _iuc1hd5t;
import '../auth/jwt_refresh_endpoint.dart' as _inwq3ztq;
import '../greetings/greeting_endpoint.dart' as _il624ik7;
import '../organisations/organisation_admin_endpoint.dart' as _i3rgiqu3;
import '../organisations/organisation_endpoint.dart' as _i1er7yka;
import '../users/user_profile_endpoint.dart' as _if34b3nc;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
    modules['serverpod_auth_idp'] = _iais.Endpoints()
      ..initializeOwnEndpoints(server);
    modules['serverpod_auth_core'] = _iacs.Endpoints()
      ..initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'emailIdp': _iuc1hd5t.EmailIdpEndpoint()
        ..initialize(
          server,
          'emailIdp',
          null,
        ),
      'jwtRefresh': _inwq3ztq.JwtRefreshEndpoint()
        ..initialize(
          server,
          'jwtRefresh',
          null,
        ),
      'greeting': _il624ik7.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
      'organisationAdmin': _i3rgiqu3.OrganisationAdminEndpoint()
        ..initialize(
          server,
          'organisationAdmin',
          null,
        ),
      'organisation': _i1er7yka.OrganisationEndpoint()
        ..initialize(
          server,
          'organisation',
          null,
        ),
      'userProfile': _if34b3nc.UserProfileEndpoint()
        ..initialize(
          server,
          'userProfile',
          null,
        ),
    };
    connectors['emailIdp'] = _is.EndpointConnector(
      name: 'emailIdp',
      endpoint: endpoints['emailIdp']!,
      methodConnectors: {
        'startOtpLogin': _is.MethodConnector(
          name: 'startOtpLogin',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startOtpLogin(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyOtpLoginCode': _is.MethodConnector(
          name: 'verifyOtpLoginCode',
          params: {
            'otpLoginRequestId': _is.ParameterDescription(
              name: 'otpLoginRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyOtpLoginCode(
                    session,
                    otpLoginRequestId: params['otpLoginRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishOtpLogin': _is.MethodConnector(
          name: 'finishOtpLogin',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpLogin(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                  ),
        ),
        'finishOtpRegistration': _is.MethodConnector(
          name: 'finishOtpRegistration',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpRegistration(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                    password: params['password'],
                  ),
        ),
        'login': _is.MethodConnector(
          name: 'login',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint).login(
                    session,
                    email: params['email'],
                    password: params['password'],
                  ),
        ),
        'startRegistration': _is.MethodConnector(
          name: 'startRegistration',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startRegistration(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyRegistrationCode': _is.MethodConnector(
          name: 'verifyRegistrationCode',
          params: {
            'accountRequestId': _is.ParameterDescription(
              name: 'accountRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyRegistrationCode(
                    session,
                    accountRequestId: params['accountRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishRegistration': _is.MethodConnector(
          name: 'finishRegistration',
          params: {
            'registrationToken': _is.ParameterDescription(
              name: 'registrationToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishRegistration(
                    session,
                    registrationToken: params['registrationToken'],
                    password: params['password'],
                  ),
        ),
        'startPasswordReset': _is.MethodConnector(
          name: 'startPasswordReset',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startPasswordReset(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyPasswordResetCode': _is.MethodConnector(
          name: 'verifyPasswordResetCode',
          params: {
            'passwordResetRequestId': _is.ParameterDescription(
              name: 'passwordResetRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyPasswordResetCode(
                    session,
                    passwordResetRequestId: params['passwordResetRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishPasswordReset': _is.MethodConnector(
          name: 'finishPasswordReset',
          params: {
            'finishPasswordResetToken': _is.ParameterDescription(
              name: 'finishPasswordResetToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'newPassword': _is.ParameterDescription(
              name: 'newPassword',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishPasswordReset(
                    session,
                    finishPasswordResetToken:
                        params['finishPasswordResetToken'],
                    newPassword: params['newPassword'],
                  ),
        ),
        'hasAccount': _is.MethodConnector(
          name: 'hasAccount',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .hasAccount(session),
        ),
      },
    );
    connectors['jwtRefresh'] = _is.EndpointConnector(
      name: 'jwtRefresh',
      endpoint: endpoints['jwtRefresh']!,
      methodConnectors: {
        'refreshAccessToken': _is.MethodConnector(
          name: 'refreshAccessToken',
          params: {
            'refreshToken': _is.ParameterDescription(
              name: 'refreshToken',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['jwtRefresh'] as _inwq3ztq.JwtRefreshEndpoint)
                      .refreshAccessToken(
                        session,
                        refreshToken: params['refreshToken'],
                      ),
        ),
      },
    );
    connectors['greeting'] = _is.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _is.MethodConnector(
          name: 'hello',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['greeting'] as _il624ik7.GreetingEndpoint).hello(
                    session,
                    params['name'],
                  ),
        ),
      },
    );
    connectors['organisationAdmin'] = _is.EndpointConnector(
      name: 'organisationAdmin',
      endpoint: endpoints['organisationAdmin']!,
      methodConnectors: {
        'listOrganisations': _is.MethodConnector(
          name: 'listOrganisations',
          params: {
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<_ijj17tio.VerificationStatus>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['organisationAdmin']
                          as _i3rgiqu3.OrganisationAdminEndpoint)
                      .listOrganisations(
                        session,
                        status: params['status'],
                      ),
        ),
        'verifyOrganisation': _is.MethodConnector(
          name: 'verifyOrganisation',
          params: {
            'organisationId': _is.ParameterDescription(
              name: 'organisationId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'decision': _is.ParameterDescription(
              name: 'decision',
              type: _is.getType<_ijj17tio.VerificationStatus>(),
              nullable: false,
            ),
            'verificationNotes': _is.ParameterDescription(
              name: 'verificationNotes',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['organisationAdmin']
                          as _i3rgiqu3.OrganisationAdminEndpoint)
                      .verifyOrganisation(
                        session,
                        organisationId: params['organisationId'],
                        decision: params['decision'],
                        verificationNotes: params['verificationNotes'],
                      ),
        ),
      },
    );
    connectors['organisation'] = _is.EndpointConnector(
      name: 'organisation',
      endpoint: endpoints['organisation']!,
      methodConnectors: {
        'createOrganisation': _is.MethodConnector(
          name: 'createOrganisation',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'organisationType': _is.ParameterDescription(
              name: 'organisationType',
              type: _is.getType<_ix5zos93.OrganisationType>(),
              nullable: false,
            ),
            'contactEmail': _is.ParameterDescription(
              name: 'contactEmail',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'registrationNumber': _is.ParameterDescription(
              name: 'registrationNumber',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'contactPhone': _is.ParameterDescription(
              name: 'contactPhone',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'website': _is.ParameterDescription(
              name: 'website',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['organisation'] as _i1er7yka.OrganisationEndpoint)
                      .createOrganisation(
                        session,
                        name: params['name'],
                        organisationType: params['organisationType'],
                        contactEmail: params['contactEmail'],
                        registrationNumber: params['registrationNumber'],
                        description: params['description'],
                        contactPhone: params['contactPhone'],
                        website: params['website'],
                      ),
        ),
        'getOrganisation': _is.MethodConnector(
          name: 'getOrganisation',
          params: {
            'organisationId': _is.ParameterDescription(
              name: 'organisationId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['organisation'] as _i1er7yka.OrganisationEndpoint)
                      .getOrganisation(
                        session,
                        params['organisationId'],
                      ),
        ),
        'listMyOrganisations': _is.MethodConnector(
          name: 'listMyOrganisations',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['organisation'] as _i1er7yka.OrganisationEndpoint)
                      .listMyOrganisations(session),
        ),
        'listVerifiedOrganisations': _is.MethodConnector(
          name: 'listVerifiedOrganisations',
          params: {
            'organisationType': _is.ParameterDescription(
              name: 'organisationType',
              type: _is.getType<_ix5zos93.OrganisationType?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['organisation'] as _i1er7yka.OrganisationEndpoint)
                      .listVerifiedOrganisations(
                        session,
                        organisationType: params['organisationType'],
                      ),
        ),
        'addMember': _is.MethodConnector(
          name: 'addMember',
          params: {
            'organisationId': _is.ParameterDescription(
              name: 'organisationId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'targetUserProfileId': _is.ParameterDescription(
              name: 'targetUserProfileId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'role': _is.ParameterDescription(
              name: 'role',
              type: _is.getType<_ij34ow9o.OrganisationRole>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['organisation'] as _i1er7yka.OrganisationEndpoint)
                      .addMember(
                        session,
                        organisationId: params['organisationId'],
                        targetUserProfileId: params['targetUserProfileId'],
                        role: params['role'],
                      ),
        ),
        'updateMemberRole': _is.MethodConnector(
          name: 'updateMemberRole',
          params: {
            'organisationId': _is.ParameterDescription(
              name: 'organisationId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'targetUserProfileId': _is.ParameterDescription(
              name: 'targetUserProfileId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'newRole': _is.ParameterDescription(
              name: 'newRole',
              type: _is.getType<_ij34ow9o.OrganisationRole>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['organisation'] as _i1er7yka.OrganisationEndpoint)
                      .updateMemberRole(
                        session,
                        organisationId: params['organisationId'],
                        targetUserProfileId: params['targetUserProfileId'],
                        newRole: params['newRole'],
                      ),
        ),
        'removeMember': _is.MethodConnector(
          name: 'removeMember',
          params: {
            'organisationId': _is.ParameterDescription(
              name: 'organisationId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'targetUserProfileId': _is.ParameterDescription(
              name: 'targetUserProfileId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['organisation'] as _i1er7yka.OrganisationEndpoint)
                      .removeMember(
                        session,
                        organisationId: params['organisationId'],
                        targetUserProfileId: params['targetUserProfileId'],
                      ),
        ),
        'assignCapability': _is.MethodConnector(
          name: 'assignCapability',
          params: {
            'organisationId': _is.ParameterDescription(
              name: 'organisationId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'capability': _is.ParameterDescription(
              name: 'capability',
              type: _is.getType<_ib26r4d3.CapabilityType>(),
              nullable: false,
            ),
            'notes': _is.ParameterDescription(
              name: 'notes',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['organisation'] as _i1er7yka.OrganisationEndpoint)
                      .assignCapability(
                        session,
                        organisationId: params['organisationId'],
                        capability: params['capability'],
                        notes: params['notes'],
                      ),
        ),
        'setCapabilityActive': _is.MethodConnector(
          name: 'setCapabilityActive',
          params: {
            'organisationId': _is.ParameterDescription(
              name: 'organisationId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'capability': _is.ParameterDescription(
              name: 'capability',
              type: _is.getType<_ib26r4d3.CapabilityType>(),
              nullable: false,
            ),
            'isActive': _is.ParameterDescription(
              name: 'isActive',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['organisation'] as _i1er7yka.OrganisationEndpoint)
                      .setCapabilityActive(
                        session,
                        organisationId: params['organisationId'],
                        capability: params['capability'],
                        isActive: params['isActive'],
                      ),
        ),
        'assignMaterial': _is.MethodConnector(
          name: 'assignMaterial',
          params: {
            'organisationId': _is.ParameterDescription(
              name: 'organisationId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'materialCategory': _is.ParameterDescription(
              name: 'materialCategory',
              type: _is.getType<_ir9i0irv.MaterialCategory>(),
              nullable: false,
            ),
            'notes': _is.ParameterDescription(
              name: 'notes',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['organisation'] as _i1er7yka.OrganisationEndpoint)
                      .assignMaterial(
                        session,
                        organisationId: params['organisationId'],
                        materialCategory: params['materialCategory'],
                        notes: params['notes'],
                      ),
        ),
        'setMaterialActive': _is.MethodConnector(
          name: 'setMaterialActive',
          params: {
            'organisationId': _is.ParameterDescription(
              name: 'organisationId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'materialCategory': _is.ParameterDescription(
              name: 'materialCategory',
              type: _is.getType<_ir9i0irv.MaterialCategory>(),
              nullable: false,
            ),
            'isActive': _is.ParameterDescription(
              name: 'isActive',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['organisation'] as _i1er7yka.OrganisationEndpoint)
                      .setMaterialActive(
                        session,
                        organisationId: params['organisationId'],
                        materialCategory: params['materialCategory'],
                        isActive: params['isActive'],
                      ),
        ),
        'addLocation': _is.MethodConnector(
          name: 'addLocation',
          params: {
            'organisationId': _is.ParameterDescription(
              name: 'organisationId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'label': _is.ParameterDescription(
              name: 'label',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'locationType': _is.ParameterDescription(
              name: 'locationType',
              type: _is.getType<_iip3k6p6.LocationType>(),
              nullable: false,
            ),
            'addressLine1': _is.ParameterDescription(
              name: 'addressLine1',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'addressLine2': _is.ParameterDescription(
              name: 'addressLine2',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'city': _is.ParameterDescription(
              name: 'city',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'state': _is.ParameterDescription(
              name: 'state',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'postalCode': _is.ParameterDescription(
              name: 'postalCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'country': _is.ParameterDescription(
              name: 'country',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'latitude': _is.ParameterDescription(
              name: 'latitude',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'longitude': _is.ParameterDescription(
              name: 'longitude',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'serviceRadiusKm': _is.ParameterDescription(
              name: 'serviceRadiusKm',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'isPrimary': _is.ParameterDescription(
              name: 'isPrimary',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['organisation'] as _i1er7yka.OrganisationEndpoint)
                      .addLocation(
                        session,
                        organisationId: params['organisationId'],
                        label: params['label'],
                        locationType: params['locationType'],
                        addressLine1: params['addressLine1'],
                        addressLine2: params['addressLine2'],
                        city: params['city'],
                        state: params['state'],
                        postalCode: params['postalCode'],
                        country: params['country'],
                        latitude: params['latitude'],
                        longitude: params['longitude'],
                        serviceRadiusKm: params['serviceRadiusKm'],
                        isPrimary: params['isPrimary'],
                      ),
        ),
        'updateLocation': _is.MethodConnector(
          name: 'updateLocation',
          params: {
            'locationId': _is.ParameterDescription(
              name: 'locationId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'label': _is.ParameterDescription(
              name: 'label',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'locationType': _is.ParameterDescription(
              name: 'locationType',
              type: _is.getType<_iip3k6p6.LocationType?>(),
              nullable: true,
            ),
            'addressLine1': _is.ParameterDescription(
              name: 'addressLine1',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'addressLine2': _is.ParameterDescription(
              name: 'addressLine2',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'city': _is.ParameterDescription(
              name: 'city',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'state': _is.ParameterDescription(
              name: 'state',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'postalCode': _is.ParameterDescription(
              name: 'postalCode',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'country': _is.ParameterDescription(
              name: 'country',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'latitude': _is.ParameterDescription(
              name: 'latitude',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'longitude': _is.ParameterDescription(
              name: 'longitude',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'serviceRadiusKm': _is.ParameterDescription(
              name: 'serviceRadiusKm',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'isPrimary': _is.ParameterDescription(
              name: 'isPrimary',
              type: _is.getType<bool?>(),
              nullable: true,
            ),
            'isActive': _is.ParameterDescription(
              name: 'isActive',
              type: _is.getType<bool?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['organisation'] as _i1er7yka.OrganisationEndpoint)
                      .updateLocation(
                        session,
                        locationId: params['locationId'],
                        label: params['label'],
                        locationType: params['locationType'],
                        addressLine1: params['addressLine1'],
                        addressLine2: params['addressLine2'],
                        city: params['city'],
                        state: params['state'],
                        postalCode: params['postalCode'],
                        country: params['country'],
                        latitude: params['latitude'],
                        longitude: params['longitude'],
                        serviceRadiusKm: params['serviceRadiusKm'],
                        isPrimary: params['isPrimary'],
                        isActive: params['isActive'],
                      ),
        ),
        'listLocations': _is.MethodConnector(
          name: 'listLocations',
          params: {
            'organisationId': _is.ParameterDescription(
              name: 'organisationId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['organisation'] as _i1er7yka.OrganisationEndpoint)
                      .listLocations(
                        session,
                        params['organisationId'],
                      ),
        ),
      },
    );
    connectors['userProfile'] = _is.EndpointConnector(
      name: 'userProfile',
      endpoint: endpoints['userProfile']!,
      methodConnectors: {
        'createProfile': _is.MethodConnector(
          name: 'createProfile',
          params: {
            'phone': _is.ParameterDescription(
              name: 'phone',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'preferredMode': _is.ParameterDescription(
              name: 'preferredMode',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['userProfile'] as _if34b3nc.UserProfileEndpoint)
                      .createProfile(
                        session,
                        phone: params['phone'],
                        preferredMode: params['preferredMode'],
                      ),
        ),
        'getMyProfile': _is.MethodConnector(
          name: 'getMyProfile',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['userProfile'] as _if34b3nc.UserProfileEndpoint)
                      .getMyProfile(session),
        ),
        'updateMyProfile': _is.MethodConnector(
          name: 'updateMyProfile',
          params: {
            'phone': _is.ParameterDescription(
              name: 'phone',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'preferredMode': _is.ParameterDescription(
              name: 'preferredMode',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['userProfile'] as _if34b3nc.UserProfileEndpoint)
                      .updateMyProfile(
                        session,
                        phone: params['phone'],
                        preferredMode: params['preferredMode'],
                      ),
        ),
      },
    );
  }
}
